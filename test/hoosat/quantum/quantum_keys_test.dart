import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoosat_mobile/hoosat/quantum/quantum_keys.dart';
import 'package:hoosat_mobile/hoosat/types/address.dart';
import 'package:hoosat_mobile/hoosat/types/address_prefix.dart';
import 'package:hoosat_mobile/hoosat/utils.dart';

// The vectors were made with the real HTND v2.19.2 wallet code (Go) from the
// PUBLIC "abandon ... about" test phrase: worthless, never funded, not secret.
List<Map<String, dynamic>> _vectors() => (jsonDecode(File(
            'test/hoosat/quantum/go_vectors_public_test_phrase.json')
        .readAsStringSync()) as List)
    .cast<Map<String, dynamic>>();

int _chainOf(String path) => int.parse(path.split('/')[1]);
int _indexOf(String path) => int.parse(path.split('/')[2]);

void main() {
  final vectors = _vectors();

  test('there are 12 Go vectors covering both chains and high indexes', () {
    expect(vectors.length, 12);
    final paths = vectors.map((v) => v['Path']).toSet();
    expect(paths, containsAll(['m/0/0', 'm/1/0', 'm/0/499', 'm/0/500']));
    expect(paths.any((p) => p.toString().endsWith('/2999')), isTrue);
  });

  for (final v in vectors) {
    final path = v['Path'] as String;
    group('Go vector $path', () {
      final bip39Seed = hexToBytes(v['BIP39Seed']);
      final chain = _chainOf(path);
      final index = _indexOf(path);

      test('ML-DSA seed is identical to Go', () {
        expect(bytesToHex(mlDsaSeedFor(bip39Seed, chain, index)),
            v['MLDSASeed']);
      });

      test('public key hash and addresses are identical to Go', () {
        final kp = deriveQuantumKeyPair(bip39Seed, chain, index);
        expect(kp.publicKey.length, kMlDsa44PublicKeySize);
        expect(bytesToHex(kp.publicKeyHash), v['PubKeyHash']);
        final main = Address.pubKeyHashMLDSA44(
            prefix: AddressPrefix.hoosat, hash: kp.publicKeyHash);
        final test = Address.pubKeyHashMLDSA44(
            prefix: AddressPrefix.hoosatTest, hash: kp.publicKeyHash);
        expect(main.encoded, v['Address']);
        expect(test.encoded, v['TestnetAddress']);
      });

      test('deterministic signature is byte-identical to Go and verifies', () {
        final kp = deriveQuantumKeyPair(bip39Seed, chain, index);
        final msg = hexToBytes(v['Message']);
        final sig = signMlDsa44(kp.secretKey, msg, deterministic: true);
        expect(sig.length, kMlDsa44SignatureSize);
        expect(bytesToHex(sig), v['SigDeterministic']);
        expect(verifyMlDsa44(kp.publicKey, msg, sig), isTrue);
      });
    });
  }

  test('randomised signatures verify, differ, and a tampered one is rejected',
      () {
    final v = vectors.first;
    final kp = deriveQuantumKeyPair(hexToBytes(v['BIP39Seed']), 0, 0);
    final msg = hexToBytes(v['Message']);
    final a = signMlDsa44(kp.secretKey, msg);
    final b = signMlDsa44(kp.secretKey, msg);
    expect(verifyMlDsa44(kp.publicKey, msg, a), isTrue);
    expect(verifyMlDsa44(kp.publicKey, msg, b), isTrue);
    expect(bytesToHex(a) == bytesToHex(b), isFalse);
    final bad = Uint8List.fromList(a)..[10] ^= 1;
    expect(verifyMlDsa44(kp.publicKey, msg, bad), isFalse);
    final otherMsg = Uint8List.fromList(msg)..[0] ^= 1;
    expect(verifyMlDsa44(kp.publicKey, otherMsg, a), isFalse);
  });

  test('wrong seed length and negative paths are refused', () {
    expect(() => mlDsaSeedFor(Uint8List(32), 0, 0), throwsArgumentError);
    expect(() => mlDsaSeedFor(Uint8List(64), -1, 0), throwsArgumentError);
    expect(() => mlDsaSeedFor(Uint8List(64), 0, -1), throwsArgumentError);
  });

  test('background derivation equals direct derivation (hashes only)',
      () async {
    final v = vectors.first;
    final seedHex = v['BIP39Seed'] as String;
    final hashes = await deriveQuantumPublicKeyHashes(
        bip39SeedHex: seedHex, chain: 0, startIndex: 0, count: 7, workers: 3);
    expect(hashes.length, 7);
    final seed = hexToBytes(seedHex);
    for (var i = 0; i < 7; i++) {
      expect(bytesToHex(hashes[i]),
          bytesToHex(deriveQuantumKeyPair(seed, 0, i).publicKeyHash));
    }
    expect(bytesToHex(hashes.first), v['PubKeyHash']);
    expect(await deriveQuantumPublicKeyHashes(
        bip39SeedHex: seedHex, chain: 0, startIndex: 0, count: 0), isEmpty);
  });
}
