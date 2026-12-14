import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoosat_mobile/hoosat/hoosat.dart';
import 'package:hoosat_mobile/hoosat/quantum/quantum_keys.dart';
import 'package:hoosat_mobile/hoosat/transaction/txscript.dart';

// Not a normal test: only runs with QW_DUMP=<file>. It signs a transaction
// with the Dart wallet code and writes it as JSON so the REAL HTND script
// engine (Go) can validate every input. Public test phrase, nothing secret.
Utxo _coin(int n, Address address, BigInt amount) => Utxo(
      address: address.encoded,
      outpoint: Outpoint(
          transactionId: n.toRadixString(16).padLeft(64, '0'), index: n),
      utxoEntry: UtxoEntry(
        amount: amount,
        scriptPublicKey: payToAddressScript(address),
        blockDaaScore: BigInt.from(1000),
        isCoinbase: false,
      ),
    );

class _S implements SignerBase, QuantumSignerBase {
  final Uint8List seed;
  final Map<String, QuantumKeyPair> keys = {};
  _S(this.seed);
  Address addr(int c, int i) {
    final kp = deriveQuantumKeyPair(seed, c, i);
    final a = Address.pubKeyHashMLDSA44(
        prefix: AddressPrefix.hoosat, hash: kp.publicKeyHash);
    keys[a.encoded] = kp;
    return a;
  }

  @override
  Future<bool> canSignForAddress(Address a) async => keys.containsKey(a.encoded);
  @override
  Future<Uint8List> sign(Uint8List d, Address a) => throw UnimplementedError();
  @override
  Future<List<Uint8List>> signMany(List<Uint8List> d, Address a) =>
      throw UnimplementedError();
  @override
  Future<({List<Uint8List> signatures, Uint8List publicKey})> signManyQuantum(
      List<Uint8List> m, Address a) async {
    final kp = keys[a.encoded]!;
    return (
      signatures: [for (final x in m) signMlDsa44(kp.secretKey, x)],
      publicKey: kp.publicKey
    );
  }
}

void main() {
  final out = Platform.environment['QW_DUMP'];
  test('dump a Dart-signed quantum transaction for the Go script engine',
      () async {
    final seed = hexToBytes((jsonDecode(File(
                    'test/hoosat/quantum/go_vectors_public_test_phrase.json')
                .readAsStringSync()) as List)
            .first['BIP39Seed'] as String);
    final s = _S(seed);
    final a0 = s.addr(0, 0), a1 = s.addr(0, 1), change = s.addr(1, 0);
    final dest = Address.publicKey(
        prefix: AddressPrefix.hoosat, publicKey: Uint8List(32)..[0] = 9);
    final utxos = [
      _coin(1, a0, BigInt.from(2000000000)),
      _coin(2, a1, BigInt.from(2000000000)),
      _coin(3, a0, BigInt.from(2000000000)),
    ];
    final tx = TransactionBuilder(utxos: utxos).createUnsignedTransaction(
        toAddress: dest,
        amountRaw: BigInt.from(4500000000),
        changeAddress: change,
        preselectedUtxos: utxos);
    await WalletService(signer: s, client: VoidHoosatClient())
        .signTransaction(tx);
    final j = {
      'version': tx.version,
      'lockTime': tx.lockTime.toInt(),
      'gas': tx.gas.toInt(),
      'subnetworkId': bytesToHex(Uint8List.fromList(tx.subnetworkId)),
      'inputs': [
        for (final i in tx.inputs)
          {
            'txId': i.previousOutpoint.transactionId,
            'index': i.previousOutpoint.index,
            'amount': i.utxoEntry.amount.toInt(),
            'spk': bytesToHex(i.utxoEntry.scriptPublicKey.scriptPublicKey),
            'spkVersion': i.utxoEntry.scriptPublicKey.version,
            'sequence': i.sequence.toInt(),
            'sigOpCount': i.sigOpCount,
            'sigScript': bytesToHex(i.signatureScript),
          }
      ],
      'outputs': [
        for (final o in tx.outputs)
          {
            'value': o.value.toInt(),
            'spk': bytesToHex(o.scriptPublicKey.scriptPublicKey),
            'spkVersion': o.scriptPublicKey.version,
          }
      ],
    };
    File(out!).writeAsStringSync(jsonEncode(j));
  }, skip: out == null ? 'set QW_DUMP=<file> to run' : false);
}
