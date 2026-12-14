import 'dart:typed_data';

import '../types/address.dart';

abstract class SignerBase {
  Future<bool> canSignForAddress(Address address);
  Future<Uint8List> sign(Uint8List data, Address address);

  /// Signs every hash in [data] with the key of ONE [address], returning the
  /// signatures in the same order. The key is found and derived once, not once
  /// per hash -- a merge signs up to 84 coins that all belong to one address,
  /// and deriving the same key 84 times was most of the time it took.
  Future<List<Uint8List>> signMany(List<Uint8List> data, Address address);
}

/// A signer that can also spend quantum-safe (ML-DSA-44) coins. Kept apart from
/// [SignerBase] so a signer that cannot (view-only, legacy, test doubles) needs
/// no change; the wallet asks `signer is QuantumSignerBase` before it signs a
/// quantum-safe input and fails clearly when it is not one.
abstract class QuantumSignerBase {
  /// Signs each 32-byte quantum message with the key of ONE quantum-safe
  /// [address]; returns the 2,420-byte signatures (same order) and that key's
  /// 1,312-byte public key.
  Future<({List<Uint8List> signatures, Uint8List publicKey})> signManyQuantum(
    List<Uint8List> messages,
    Address address,
  );
}
