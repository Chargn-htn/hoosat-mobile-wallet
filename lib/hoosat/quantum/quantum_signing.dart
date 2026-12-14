import 'dart:convert';
import 'dart:typed_data';

import 'package:pointycastle/export.dart' show SHA256Digest;

import '../types/address.dart';
import 'quantum_keys.dart';

/// Quantum-safe (ML-DSA-44) spending rules, as HTND 2.19.x checks them.

const kTransactionSigningMlDsa44Domain = 'TransactionSigningHashMLDSA44';

/// OP_PUSHDATA2: a push whose length is 256..65535 bytes, length as 2 bytes LE.
const _opPushData2 = 0x4d;

/// signature (2,420) + sighash type (1), then the public key (1,312), each
/// behind OP_PUSHDATA2 + a 2-byte length: 3 + 2,421 + 3 + 1,312.
const kQuantumSignatureScriptSize = 3 +
    (kMlDsa44SignatureSize + 1) +
    3 +
    kMlDsa44PublicKeySize; // 3,739

/// Most quantum-safe inputs one standard transaction can hold: each input is
/// about 3.9 KB plus 1,000 for its signature check, against a 100,000 limit.
const kMaxQuantumInputsPerTransaction = 20;

bool isQuantumAddress(Address address) => address.maybeMap(
      pubKeyHashMLDSA44: (_) => true,
      orElse: () => false,
    );

Uint8List _sha256(Uint8List data) {
  final d = SHA256Digest();
  return d.process(data);
}

/// The message ML-DSA signs: the ordinary signature hash of the input, put
/// through SHA-256 under the quantum domain, so a signature made for one scheme
/// can never be replayed as a message of another (HTND
/// `CalculateSignatureHashMLDSA44`).
Uint8List quantumSigningMessage(Uint8List schnorrSignatureHash) {
  if (schnorrSignatureHash.length != 32) {
    throw ArgumentError('A signature hash is 32 bytes');
  }
  final domainHash =
      _sha256(Uint8List.fromList(utf8.encode(kTransactionSigningMlDsa44Domain)));
  return _sha256(Uint8List.fromList([...domainHash, ...schnorrSignatureHash]));
}

/// The input's signature script: push(signature + sighash type) push(public key).
Uint8List quantumSignatureScript({
  required Uint8List signature,
  required int sigHashType,
  required Uint8List publicKey,
}) {
  if (signature.length != kMlDsa44SignatureSize) {
    throw ArgumentError('An ML-DSA-44 signature is $kMlDsa44SignatureSize bytes');
  }
  if (publicKey.length != kMlDsa44PublicKeySize) {
    throw ArgumentError('An ML-DSA-44 public key is $kMlDsa44PublicKeySize bytes');
  }
  final sigPush = signature.length + 1;
  final out = BytesBuilder()
    ..addByte(_opPushData2)
    ..addByte(sigPush & 0xff)
    ..addByte((sigPush >> 8) & 0xff)
    ..add(signature)
    ..addByte(sigHashType)
    ..addByte(_opPushData2)
    ..addByte(publicKey.length & 0xff)
    ..addByte((publicKey.length >> 8) & 0xff)
    ..add(publicKey);
  final script = out.toBytes();
  assert(script.length == kQuantumSignatureScriptSize);
  return script;
}
