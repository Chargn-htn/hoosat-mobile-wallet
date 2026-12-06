import 'dart:typed_data';

import '../types/address.dart';
import 'types.dart';

// Script public key versions for address types.
const kAddressPublicKeyScriptPublicKeyVersion = 0;
const kAddressPublicKeyECDSAScriptPublicKeyVersion = 0;
const kAddressPubKeyHashMLDSA44ScriptPublicKeyVersion = 0;
const kAddressScriptHashScriptPublicKeyVersion = 0;

const kOpDup = 118;
const kOpEqual = 135;
const kOpEqualVerify = 136;
const kOpBlake2b = 170;
const kOpCheckSigECDSA = 171;
const kOpCheckSig = 172;
const kOpCheckSigMLDSA44 = 166;

Uint8List payToPubKeyScript(Uint8List publicKey) {
  return Uint8List.fromList(
    [publicKey.length, ...publicKey, kOpCheckSig],
  );
}

Uint8List payToPubKeyScriptECDSA(Uint8List publicKey) {
  return Uint8List.fromList(
    [publicKey.length, ...publicKey, kOpCheckSigECDSA],
  );
}

Uint8List payToScriptHashScript(Uint8List hash) {
  return Uint8List.fromList([kOpBlake2b, hash.length, ...hash, kOpEqual]);
}

/// Pay to a quantum-safe (ML-DSA-44) public key hash:
/// OP_DUP OP_BLAKE2B <32-byte hash> OP_EQUALVERIFY OP_CHECKSIGMLDSA44.
/// Only the output side is needed to PAY such an address; spending from one
/// needs the signing code that comes in a later change.
Uint8List payToPubKeyHashMLDSA44Script(Uint8List hash) {
  return Uint8List.fromList([
    kOpDup,
    kOpBlake2b,
    hash.length,
    ...hash,
    kOpEqualVerify,
    kOpCheckSigMLDSA44,
  ]);
}

ScriptPublicKey payToAddressScript(Address address) {
  return address.map(
    publicKey: (address) {
      return ScriptPublicKey(
        scriptPublicKey: payToPubKeyScript(address.scriptAddress()),
        version: kAddressPublicKeyScriptPublicKeyVersion,
      );
    },
    pubKeyECDSA: (address) {
      return ScriptPublicKey(
        scriptPublicKey: payToPubKeyScriptECDSA(address.scriptAddress()),
        version: kAddressPublicKeyECDSAScriptPublicKeyVersion,
      );
    },
    pubKeyHashMLDSA44: (address) {
      return ScriptPublicKey(
        scriptPublicKey: payToPubKeyHashMLDSA44Script(address.scriptAddress()),
        version: kAddressPubKeyHashMLDSA44ScriptPublicKeyVersion,
      );
    },
    scriptHash: (address) {
      return ScriptPublicKey(
        scriptPublicKey: payToScriptHashScript(address.scriptAddress()),
        version: kAddressScriptHashScriptPublicKeyVersion,
      );
    },
  );
}
