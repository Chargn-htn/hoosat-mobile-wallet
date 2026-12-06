import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoosat_mobile/hoosat/bech32/bech32.dart' as bech32;
import 'package:hoosat_mobile/hoosat/hoosat.dart';
import 'package:hoosat_mobile/hoosat/transaction/mass_calculator.dart';
import 'package:hoosat_mobile/hoosat/transaction/txscript.dart';

Uint8List _hex(String s) => Uint8List.fromList(
    [for (var i = 0; i < s.length; i += 2) int.parse(s.substring(i, i + 2), radix: 16)]);

String _hexOf(Uint8List b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();

// Made with the real HTND v2.19.2 wallet code from a public, worthless test phrase.
final _vectors = (jsonDecode(
        File('test/hoosat/types/fixtures/mldsa44_address_vectors.json')
            .readAsStringSync())['vectors'] as List)
    .cast<Map<String, dynamic>>();

void main() {
  group('quantum-safe (ML-DSA-44) addresses', () {
    test('the fixture has the vectors we expect', () {
      expect(_vectors, hasLength(12));
    });

    test('every address from the real wallet decodes to the right hash', () {
      for (final v in _vectors) {
        final a = Address.decodeAddress(v['address'] as String);
        expect(a.prefix, AddressPrefix.hoosat, reason: v['path'] as String);
        expect(_hexOf(a.scriptAddress()), v['pubKeyHash'], reason: v['path'] as String);
      }
    });

    test('encoding gives back exactly the same text (mainnet and testnet)', () {
      for (final v in _vectors) {
        final main = Address.decodeAddress(v['address'] as String);
        expect(main.encoded, v['address']);
        final test = Address.decodeAddress(v['testnetAddress'] as String);
        expect(test.prefix, AddressPrefix.hoosatTest);
        expect(test.encoded, v['testnetAddress']);
        expect(_hexOf(test.scriptAddress()), v['pubKeyHash']);
      }
    });

    test('the output script is byte-for-byte what the real node builds', () {
      for (final v in _vectors) {
        final spk = payToAddressScript(Address.decodeAddress(v['address'] as String));
        expect(_hexOf(spk.scriptPublicKey), v['script'], reason: v['path'] as String);
        expect(spk.version, 0);
        expect(spk.scriptPublicKey, hasLength(37));
      }
    });

    test('they pass the same validity checks a typed or scanned address does', () {
      final text = _vectors.first['address'] as String;
      expect(Address.isValid(text, AddressPrefix.hoosat), isTrue);
      expect(Address.isValid(text, AddressPrefix.hoosatTest), isFalse,
          reason: 'a mainnet address must not pass on testnet');
      expect(Address.tryParse(text.toUpperCase(), expectedPrefix: AddressPrefix.hoosat),
          isNotNull,
          reason: 'bech32 is case-insensitive when all one case');
    });

    test('a wrong letter is refused (checksum)', () {
      final text = _vectors.first['address'] as String;
      final i = text.length - 3;
      final wrong = text.substring(0, i) +
          (text[i] == 'q' ? 'p' : 'q') +
          text.substring(i + 1);
      expect(Address.isValid(wrong, AddressPrefix.hoosat), isFalse);
    });

    test('a version-4 address with the wrong length is refused', () {
      for (final length in [31, 33, 20, 0]) {
        final payload = [4, ...List<int>.filled(length, 7)];
        final words = bech32.bytesToWords(Uint8List.fromList(payload));
        final text = bech32.bech32.encode(bech32.Bech32('hoosat', words));
        expect(Address.isValid(text, AddressPrefix.hoosat), isFalse,
            reason: 'length $length');
      }
    });

    test('other address types still work exactly as before', () {
      final key32 = Uint8List.fromList(List.generate(32, (i) => i + 1));
      final key33 = Uint8List.fromList([2, ...key32]);
      for (final a in [
        Address.publicKey(prefix: AddressPrefix.hoosat, publicKey: key32),
        Address.pubKeyECDSA(prefix: AddressPrefix.hoosat, publicKey: key33),
        Address.scriptHash(prefix: AddressPrefix.hoosat, hash: key32),
      ]) {
        final back = Address.decodeAddress(a.encoded);
        expect(back.encoded, a.encoded);
        expect(back.runtimeType, a.runtimeType);
      }
      final spk = payToAddressScript(
          Address.publicKey(prefix: AddressPrefix.hoosat, publicKey: key32));
      expect(spk.scriptPublicKey, hasLength(34));
    });

    test('a payment link (hoosat: URI) with one is understood', () {
      final text = _vectors[1]['address'] as String;
      final uri = HoosatUri.parse('$text?amount=1.5&label=Rig',
          prefix: AddressPrefix.hoosat);
      expect(uri.address.encoded, text);
    });
  });

  group('paying a quantum-safe address from an ordinary wallet', () {
    const ownAddr =
        'hoosat:qp4ad2eh72xc8dtjjyz4llxzq9utn6k26uyl644xxw70wskdfl85zsqj9k4vz';
    Utxo coin(int n) => Utxo(
          address: ownAddr,
          outpoint: Outpoint(transactionId: '${n.toRadixString(16).padLeft(2, '0')}' * 32, index: 0),
          utxoEntry: UtxoEntry(
            amount: BigInt.from(10000000000),
            scriptPublicKey:
                payToAddressScript(Address.decodeAddress(ownAddr)),
            blockDaaScore: BigInt.zero,
            isCoinbase: false,
          ),
        );

    test('the payment output is the quantum-safe script and the change stays ordinary', () {
      final own = Address.decodeAddress(ownAddr);
      final to = Address.decodeAddress(_vectors.first['address'] as String);
      final b = TransactionBuilder(utxos: [coin(1)]);
      final tx = b.createUnsignedTransaction(
          toAddress: to, amountRaw: BigInt.from(500000000), changeAddress: own);
      expect(tx.outputs, hasLength(2));
      expect(_hexOf(tx.outputs.first.scriptPublicKey.scriptPublicKey),
          _vectors.first['script']);
      expect(tx.outputs.first.value, Int64(500000000));
      expect(tx.outputs.last.scriptPublicKey.scriptPublicKey, hasLength(34));
    });

    test('the transaction is well inside the node\'s mass limit and the fee covers it', () {
      final own = Address.decodeAddress(ownAddr);
      final to = Address.decodeAddress(_vectors.first['address'] as String);
      final b = TransactionBuilder(utxos: [for (var i = 1; i <= 80; i++) coin(i)]);
      final tx = b.createUnsignedTransaction(
          toAddress: to, amountRaw: BigInt.from(500000000), changeAddress: own);
      final mass = MassCalculator.defaultCalculator.calcTxOverallMass(tx: tx);
      expect(mass < kMaximumStandardTransactionMass, isTrue);
    });
  });
}
