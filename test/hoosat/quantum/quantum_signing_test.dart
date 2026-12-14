import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoosat_mobile/hoosat/hoosat.dart';
import 'package:hoosat_mobile/hoosat/quantum/quantum_keys.dart';
import 'package:hoosat_mobile/hoosat/quantum/quantum_signing.dart';
import 'package:hoosat_mobile/hoosat/transaction/mass_calculator.dart';
import 'package:hoosat_mobile/hoosat/transaction/txscript.dart';

// Public "abandon ... about" test phrase seed (worthless, never funded).
final _bip39Seed = hexToBytes(
    (jsonDecode(File('test/hoosat/quantum/go_vectors_public_test_phrase.json')
            .readAsStringSync()) as List)
        .first['BIP39Seed'] as String);

/// A signer holding the test phrase: quantum keys for m/0/<i> and m/1/<i>.
class _QuantumTestSigner implements SignerBase, QuantumSignerBase {
  final Map<String, QuantumKeyPair> keys = {};
  final calls = <int>[];

  Address addressAt(int chain, int index) {
    final kp = deriveQuantumKeyPair(_bip39Seed, chain, index);
    final a = Address.pubKeyHashMLDSA44(
        prefix: AddressPrefix.hoosatTest, hash: kp.publicKeyHash);
    keys[a.encoded] = kp;
    return a;
  }

  @override
  Future<bool> canSignForAddress(Address address) async =>
      keys.containsKey(address.encoded);

  @override
  Future<Uint8List> sign(Uint8List data, Address address) =>
      throw UnsupportedError('classic signing is not used here');

  @override
  Future<List<Uint8List>> signMany(List<Uint8List> data, Address address) =>
      throw UnsupportedError('classic signing is not used here');

  @override
  Future<({List<Uint8List> signatures, Uint8List publicKey})> signManyQuantum(
      List<Uint8List> messages, Address address) async {
    final kp = keys[address.encoded]!;
    calls.add(messages.length);
    return (
      signatures: [for (final m in messages) signMlDsa44(kp.secretKey, m)],
      publicKey: kp.publicKey,
    );
  }
}

Utxo _coin(int n, Address address, BigInt amount) => Utxo(
      address: address.encoded,
      outpoint: Outpoint(
          transactionId: n.toRadixString(16).padLeft(64, '0'), index: 0),
      utxoEntry: UtxoEntry(
        amount: amount,
        scriptPublicKey: payToAddressScript(address),
        blockDaaScore: BigInt.from(1000),
        isCoinbase: false,
      ),
    );

BigInt _hoo(num n) => BigInt.from((n * 100000000).round());

void main() {
  late _QuantumTestSigner signer;
  late Address q0, q1, qChange;
  late Address classic;

  setUp(() {
    signer = _QuantumTestSigner();
    q0 = signer.addressAt(0, 0);
    q1 = signer.addressAt(0, 1);
    qChange = signer.addressAt(1, 0);
    classic = Address.publicKey(
        prefix: AddressPrefix.hoosatTest, publicKey: Uint8List(32)..[0] = 7);
  });

  test('signature script layout: PUSHDATA2 sig+type, PUSHDATA2 public key', () {
    final sig = Uint8List(kMlDsa44SignatureSize)..[0] = 1;
    final pk = Uint8List(kMlDsa44PublicKeySize)..[0] = 2;
    final s = quantumSignatureScript(
        signature: sig, sigHashType: 1, publicKey: pk);
    expect(s.length, 3739);
    expect(s.length, kQuantumSignatureScriptSize);
    expect(s.sublist(0, 3), [0x4d, 0x75, 0x09]); // 2421 = 0x0975 little endian
    expect(s[3], 1);
    expect(s[3 + 2420], 1, reason: 'sighash type follows the signature');
    expect(s.sublist(3 + 2421, 3 + 2421 + 3), [0x4d, 0x20, 0x05]); // 1312
    expect(s[3 + 2421 + 3], 2);
    expect(() => quantumSignatureScript(
        signature: Uint8List(10), sigHashType: 1, publicKey: pk),
        throwsArgumentError);
    expect(() => quantumSignatureScript(
        signature: sig, sigHashType: 1, publicKey: Uint8List(10)),
        throwsArgumentError);
  });

  test('quantum message is SHA-256 under its own domain, not the raw hash', () {
    final h = Uint8List.fromList(List.generate(32, (i) => i));
    final m = quantumSigningMessage(h);
    expect(m.length, 32);
    expect(bytesToHex(m) == bytesToHex(h), isFalse);
    expect(bytesToHex(quantumSigningMessage(h)), bytesToHex(m));
    final h2 = Uint8List.fromList(h)..[0] ^= 1;
    expect(bytesToHex(quantumSigningMessage(h2)) == bytesToHex(m), isFalse);
    expect(() => quantumSigningMessage(Uint8List(31)), throwsArgumentError);
  });

  test('a quantum input is planned with the real 3,739-byte script size', () {
    final b = TransactionBuilder(utxos: [_coin(1, q0, _hoo(50))]);
    final tx = b.createUnsignedTransaction(
        toAddress: classic, amountRaw: _hoo(10), changeAddress: qChange);
    expect(tx.inputs.single.signatureScript.length, kQuantumSignatureScriptSize);
    expect(tx.inputs.single.sigOpCount, 1);
    final mass = MassCalculator.defaultCalculator.calcTxOverallMass(tx: tx);
    // one 3.7 KB input + sigop mass: well above a classic one, far below the cap
    expect(mass > BigInt.from(4500), isTrue);
    expect(mass < BigInt.from(8000), isTrue);
  });

  test('a classic input is unchanged: 66-byte placeholder, small mass', () {
    final b = TransactionBuilder(utxos: [_coin(1, classic, _hoo(50))]);
    final tx = b.createUnsignedTransaction(
        toAddress: q0, amountRaw: _hoo(10), changeAddress: classic);
    expect(tx.inputs.single.signatureScript.length, 66);
    final mass = MassCalculator.defaultCalculator.calcTxOverallMass(tx: tx);
    expect(mass < BigInt.from(3000), isTrue);
  });

  test('20 quantum inputs fit the standard mass limit, 21 are refused', () {
    int massFor(int n) {
      final utxos = [for (var i = 0; i < n; i++) _coin(i + 1, q0, _hoo(5))];
      final tx = TransactionBuilder(utxos: utxos).createUnsignedTransaction(
          toAddress: classic,
          amountRaw: _hoo(n * 5 - 1),
          changeAddress: qChange,
          preselectedUtxos: utxos);
      return MassCalculator.defaultCalculator
          .calcTxOverallMass(tx: tx)
          .toInt();
    }

    expect(massFor(20) < kMaximumStandardTransactionMass.toInt(), isTrue,
        reason: '20 inputs must be standard');
    expect(() => massFor(21), throwsA(isA<TooManyQuantumInputsException>()));
  });

  test('change from a quantum coin may never go to a classic address', () {
    final utxos = [_coin(1, q0, _hoo(50))];
    expect(
        () => TransactionBuilder(utxos: utxos).createUnsignedTransaction(
            toAddress: classic, amountRaw: _hoo(10), changeAddress: classic),
        throwsA(isA<ChangeNotQuantumSafeException>()));
    // and a mixed send (classic + quantum inputs) follows the same rule
    final mixed = [_coin(1, q0, _hoo(30)), _coin(2, classic, _hoo(30))];
    expect(
        () => TransactionBuilder(utxos: mixed).createUnsignedTransaction(
            toAddress: classic,
            amountRaw: _hoo(40),
            changeAddress: classic,
            preselectedUtxos: mixed),
        throwsA(isA<ChangeNotQuantumSafeException>()));
  });

  test('upgrade shape: classic coins to a quantum address is allowed', () {
    final utxos = [_coin(1, classic, _hoo(30)), _coin(2, classic, _hoo(30))];
    final tx = TransactionBuilder(utxos: utxos).createUnsignedTransaction(
        toAddress: q0,
        amountRaw: _hoo(59),
        changeAddress: q0,
        preselectedUtxos: utxos);
    expect(tx.outputs.length >= 1, isTrue);
  });

  test('signing: every input verifies, two addresses, one signer call each',
      () async {
    final utxos = [
      _coin(1, q0, _hoo(20)),
      _coin(2, q1, _hoo(20)),
      _coin(3, q0, _hoo(20)),
    ];
    final tx = TransactionBuilder(utxos: utxos).createUnsignedTransaction(
        toAddress: classic,
        amountRaw: _hoo(50),
        changeAddress: qChange,
        preselectedUtxos: utxos);
    final service = WalletService(signer: signer, client: VoidHoosatClient());
    await service.signTransaction(tx);

    expect(signer.calls.length, 2, reason: 'one call per address');
    expect(signer.calls..sort(), [1, 2]);

    final reused = SighashReusedValues();
    for (var i = 0; i < tx.inputs.length; i++) {
      final script = tx.inputs[i].signatureScript;
      expect(script.length, kQuantumSignatureScriptSize);
      expect(script[0], 0x4d);
      final sigPlusType = script.sublist(3, 3 + 2421);
      expect(sigPlusType.last, SigHashType.sigHashAll.raw);
      final sig = Uint8List.fromList(sigPlusType.sublist(0, 2420));
      final pk = Uint8List.fromList(
          script.sublist(3 + 2421 + 3, 3 + 2421 + 3 + 1312));
      final hash = calculateSignatureHashSchnorr(
        tx: tx,
        inputIndex: i,
        hashType: SigHashType.sigHashAll,
        sighashReusedValues: reused,
      );
      expect(verifyMlDsa44(pk, quantumSigningMessage(hash), sig), isTrue,
          reason: 'input $i must verify against the quantum message');
      // and NOT against the plain Schnorr hash (domain separation)
      expect(verifyMlDsa44(pk, hash, sig), isFalse);
      // the key in the script hashes to the address the coin sits on
      expect(
          bytesToHex(quantumPublicKeyHash(pk)),
          bytesToHex(
              Address.decodeAddress(utxos[i].address).scriptAddress()));
    }
  });

  test('a signer that cannot do quantum fails clearly, not half signed',
      () async {
    final utxos = [_coin(1, q0, _hoo(20))];
    final tx = TransactionBuilder(utxos: utxos).createUnsignedTransaction(
        toAddress: classic,
        amountRaw: _hoo(5),
        changeAddress: qChange,
        preselectedUtxos: utxos);
    final service =
        WalletService(signer: _ClassicOnlySigner(), client: VoidHoosatClient());
    await expectLater(
        service.signTransaction(tx), throwsA(isA<UnsupportedError>()));
    expect(tx.inputs.single.signatureScript.every((b) => b == 0), isTrue);
  });
}

class _ClassicOnlySigner implements SignerBase {
  @override
  Future<bool> canSignForAddress(Address address) async => false;
  @override
  Future<Uint8List> sign(Uint8List data, Address address) =>
      throw UnimplementedError();
  @override
  Future<List<Uint8List>> signMany(List<Uint8List> data, Address address) =>
      throw UnimplementedError();
}
