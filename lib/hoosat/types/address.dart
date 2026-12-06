import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../bech32/bech32.dart' as bech32;
import '../utils.dart';
import 'address_prefix.dart';

part 'address.freezed.dart';

const kAddressIdPubKey = 0x00;
const kAddressIdPubKeyECDSA = 0x01;
const kAddressIdPubKeyHashMLDSA44 = 0x04;
const kAddressIdScriptHash = 0x08;

const kPublicKeyLength = 32;
const kPublicKeySizeECDSA = 33;

/// A quantum-safe (ML-DSA-44) address holds only the BLAKE2b-256 hash of the
/// 1312-byte public key, never the key itself.
const kPublicKeyHashLengthMLDSA44 = 32;

class UnknownAddressTypeException implements Exception {
  final int type;

  UnknownAddressTypeException(this.type);

  @override
  String toString() => 'UnknownAddressType: $type';
}

@freezed
class Address with _$Address {
  Address._();
  @Assert('publicKey.length == kPublicKeyLength')
  factory Address.publicKey({
    required AddressPrefix prefix,
    required Uint8List publicKey,
  }) = _AddressPublicKey;

  @Assert('publicKey.length == kPublicKeySizeECDSA')
  factory Address.pubKeyECDSA({
    required AddressPrefix prefix,
    required Uint8List publicKey,
  }) = _AddressPubKeyECDSA;

  @Assert('hash.length == kPublicKeyHashLengthMLDSA44')
  factory Address.pubKeyHashMLDSA44({
    required AddressPrefix prefix,
    required Uint8List hash,
  }) = _AddressPubKeyHashMLDSA44;

  factory Address.scriptHash({
    required AddressPrefix prefix,
    required Uint8List hash,
  }) = _AddressScriptHash;

  String encodeAddress() {
    return when(
      publicKey: (prefix, publicKey) => _encodeAddress(
        prefix: prefix,
        payload: publicKey,
        version: kAddressIdPubKey,
      ),
      pubKeyECDSA: (prefix, publicKey) => _encodeAddress(
        prefix: prefix,
        payload: publicKey,
        version: kAddressIdPubKeyECDSA,
      ),
      pubKeyHashMLDSA44: (prefix, hash) => _encodeAddress(
        prefix: prefix,
        payload: hash,
        version: kAddressIdPubKeyHashMLDSA44,
      ),
      scriptHash: (prefix, hash) => _encodeAddress(
        prefix: prefix,
        payload: hash,
        version: kAddressIdScriptHash,
      ),
    );
  }

  String _encodeAddress({
    required AddressPrefix prefix,
    required Uint8List payload,
    required int version,
  }) {
    final words = bech32.bytesToWords(([version] + payload).asUint8List());
    final data = bech32.Bech32(prefix.toString(), words);
    final address = bech32.bech32.encode(data);
    return address;
  }

  static Address decodeAddress(
    String address, [
    AddressPrefix expectedPrefix = AddressPrefix.unknown,
  ]) {
    final decoded = bech32.bech32.decode(address);
    final prefix = AddressPrefix.parseBech32Prefix(decoded.hrp);

    if (expectedPrefix != AddressPrefix.unknown && expectedPrefix != prefix) {
      throw Exception('Invalid prefix');
    }

    final data = bech32.wordsToBytes(decoded.data.asUint8List());
    final version = data.first;
    final payload = data.sublist(1);

    switch (version) {
      case kAddressIdPubKey:
        return Address.publicKey(prefix: prefix, publicKey: payload);
      case kAddressIdPubKeyECDSA:
        return Address.pubKeyECDSA(prefix: prefix, publicKey: payload);
      case kAddressIdPubKeyHashMLDSA44:
        if (payload.length != kPublicKeyHashLengthMLDSA44) {
          throw Exception('Invalid quantum-safe address length');
        }
        return Address.pubKeyHashMLDSA44(prefix: prefix, hash: payload);
      case kAddressIdScriptHash:
        return Address.scriptHash(prefix: prefix, hash: payload);
      default:
        throw UnknownAddressTypeException(version);
    }
  }

  Uint8List scriptAddress() {
    return when(
      publicKey: (_, publicKey) => Uint8List.fromList(publicKey),
      pubKeyECDSA: (_, publicKey) => Uint8List.fromList(publicKey),
      pubKeyHashMLDSA44: (_, hash) => Uint8List.fromList(hash),
      scriptHash: (_, hash) => Uint8List.fromList(hash),
    );
  }

  bool isForPrefix(AddressPrefix prefix) => this.prefix == prefix;

  @override
  String toString() => encoded;

  late final String encoded = encodeAddress();

  static Address? tryParse(
    String address, {
    required AddressPrefix expectedPrefix,
  }) {
    try {
      return decodeAddress(address, expectedPrefix);
    } catch (_) {
      return null;
    }
  }

  static bool isValid(String address, AddressPrefix expectedPrefix) =>
      Address.tryParse(address, expectedPrefix: expectedPrefix) != null;

  factory Address.fromJson(String json) {
    return decodeAddress(json);
  }

  String toJson() {
    return encoded;
  }
}
