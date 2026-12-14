import 'dart:convert';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:pointycastle/export.dart' show Blake2bDigest;
import 'package:pqcrypto/pqcrypto.dart';

import '../utils.dart';

/// Quantum-safe (ML-DSA-44) keys for the wallet.
///
/// Compatible, byte for byte, with the HTND wallet (`htnwallet`, v2.19.x):
/// the same 24 words give the same quantum-safe addresses and signatures.
/// The rules (verified against the HTND source and 12 Go test vectors):
///  * The ML-DSA seed is keyed BLAKE2b-256 over
///    "HoosatMLDSA44KeySeed" || 0x00 || "m/<chain>/<index>",
///    keyed with the 64-byte BIP39 seed made with an EMPTY passphrase.
///  * Keys are standard ML-DSA-44 key generation from that 32-byte seed.
///  * There is NO public derivation: every key needs the seed.
///  * The address is version 4 + BLAKE2b-256 of the 1,312-byte public key.

const kMlDsa44PublicKeySize = 1312;
const kMlDsa44SecretKeySize = 2560;
const kMlDsa44SignatureSize = 2420;
const kMlDsaSeedDomain = 'HoosatMLDSA44KeySeed';

/// Chains, as in the wallet's key tree (0 = receive, 1 = change).
const kQuantumChainReceive = 0;
const kQuantumChainChange = 1;

final _params = DilithiumParams.mlDsa44;

Uint8List _blake2b256(Uint8List data, {Uint8List? key}) {
  final d = key == null
      ? Blake2bDigest(digestSize: 32)
      : Blake2bDigest(digestSize: 32, key: key);
  d.update(data, 0, data.length);
  final out = Uint8List(32);
  d.doFinal(out, 0);
  return out;
}

/// The 32-byte ML-DSA seed for `m/<chain>/<index>`.
/// [bip39Seed] must be the 64-byte seed of the words with an EMPTY passphrase.
Uint8List mlDsaSeedFor(Uint8List bip39Seed, int chain, int index) {
  if (bip39Seed.length != 64) {
    throw ArgumentError('The BIP39 seed must be 64 bytes');
  }
  if (chain < 0 || index < 0) {
    throw ArgumentError('Negative chain or index');
  }
  final message = Uint8List.fromList([
    ...utf8.encode(kMlDsaSeedDomain),
    0,
    ...utf8.encode('m/$chain/$index'),
  ]);
  return _blake2b256(message, key: bip39Seed);
}

class QuantumKeyPair {
  final Uint8List publicKey;
  final Uint8List secretKey;
  const QuantumKeyPair({required this.publicKey, required this.secretKey});

  /// BLAKE2b-256 of the public key: what the address and the script hold.
  Uint8List get publicKeyHash => _blake2b256(publicKey);
}

QuantumKeyPair deriveQuantumKeyPair(Uint8List bip39Seed, int chain, int index) {
  final seed = mlDsaSeedFor(bip39Seed, chain, index);
  final (pk, sk) = MlDsa.generateKeyPairSeeded(_params, seed);
  return QuantumKeyPair(publicKey: pk, secretKey: sk);
}

Uint8List quantumPublicKeyHash(Uint8List publicKey) => _blake2b256(publicKey);

/// ML-DSA-44 signature of [message] (the 32-byte quantum signature hash).
/// Randomised ("hedged"), as the wallet uses; [deterministic] is for tests.
Uint8List signMlDsa44(
  Uint8List secretKey,
  Uint8List message, {
  bool deterministic = false,
}) {
  return deterministic
      ? MlDsa.signDeterministic(secretKey, message, _params)
      : MlDsa.sign(secretKey, message, _params);
}

bool verifyMlDsa44(Uint8List publicKey, Uint8List message, Uint8List sig) {
  return MlDsa.verify(publicKey, message, sig, _params);
}

// ---------------------------------------------------------------- background

List<Uint8List> _hashesWorker((String, int, int, int) a) {
  final seed = hexToBytes(a.$1);
  return [
    for (var i = a.$3; i < a.$3 + a.$4; i++)
      deriveQuantumKeyPair(seed, a.$2, i).publicKeyHash,
  ];
}

/// Public-key hashes for `m/<chain>/<start ..< start+count>`, computed on
/// background workers so the screen keeps drawing. Only the hashes come back
/// (public data); the seed stays inside the workers for the call's duration.
Future<List<Uint8List>> deriveQuantumPublicKeyHashes({
  required String bip39SeedHex,
  required int chain,
  required int startIndex,
  required int count,
  int workers = 3,
}) async {
  if (count <= 0) return <Uint8List>[];
  final w = max(1, min(workers, count));
  final per = (count / w).ceil();
  final jobs = <Future<List<Uint8List>>>[];
  for (var from = 0; from < count; from += per) {
    final n = min(per, count - from);
    final start = startIndex + from;
    jobs.add(Isolate.run(() => _hashesWorker((bip39SeedHex, chain, start, n))));
  }
  return [for (final part in await Future.wait(jobs)) ...part];
}
