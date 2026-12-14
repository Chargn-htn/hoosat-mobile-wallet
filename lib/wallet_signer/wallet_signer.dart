import 'dart:async';
import '../hoosat/quantum/quantum_keys.dart';
import 'dart:typed_data';

import '../hoosat/hoosat.dart';
import '../wallet_address/wallet_address_notifier.dart';
import '../wallet_auth/wallet_auth_notifier.dart';

class WalletSigner implements SignerBase, QuantumSignerBase {
  final WalletAddressNotifier _wallet;
  final WalletAuthNotifier _walletAuth;

  const WalletSigner(this._wallet, this._walletAuth);

  @override
  Future<bool> canSignForAddress(Address address) async {
    return _wallet.containsAddress(address.toString());
  }

  /// (type, index) of the address in the wallet's key tree; throws if it is
  /// not one of ours.
  (int, int) _pathOf(Address address) {
    var index = _wallet.indexOfReceiveAddress(address.encoded);
    if (index != null) return (0, index);
    index = _wallet.indexOfChangeAddress(address.encoded);
    if (index != null) return (1, index);
    throw Exception('Address not found');
  }

  @override
  Future<Uint8List> sign(Uint8List data, Address address) async {
    final (typeIndex, index) = _pathOf(address);
    return _walletAuth.sign(data, typeIndex: typeIndex, index: index);
  }

  @override
  Future<List<Uint8List>> signMany(
      List<Uint8List> data, Address address) async {
    final (typeIndex, index) = _pathOf(address);
    return _walletAuth.signMany(data, typeIndex: typeIndex, index: index);
  }

  /// Quantum-safe (ML-DSA-44): finds the pool address's place in the key tree
  /// (m/<chain>/<index>) and signs with that key.
  @override
  Future<({List<Uint8List> signatures, Uint8List publicKey})> signManyQuantum(
      List<Uint8List> messages, Address address) async {
    final path = _wallet.quantumPathOf(address.encoded);
    if (path == null) throw Exception('Address not found');
    final result = await _walletAuth.signManyQuantum(messages,
        chain: path.$1, index: path.$2);
    // The key we signed with must be the one the address commits to; if the
    // stored pool and the seed ever disagreed, stop here instead of sending a
    // transaction the node will reject.
    final hash = quantumPublicKeyHash(result.publicKey);
    final want = address.scriptAddress();
    var same = hash.length == want.length;
    for (var i = 0; same && i < hash.length; i++) {
      same = hash[i] == want[i];
    }
    if (!same) {
      throw StateError('The quantum-safe key does not match this address');
    }
    return result;
  }
}
