import 'dart:typed_data';

import '../hoosat/hoosat.dart';
import '../wallet_auth/wallet_auth_notifier.dart';
import 'wallet_address.dart';
import 'wallet_address_notifier.dart';

/// The quantum-safe address pool.
///
/// ML-DSA-44 keys cannot be derived from the kpub, so the wallet makes a pool
/// of public-key hashes (public data) while it is unlocked and keeps only those.
/// Every pool address is `m/<chain>/<index>` of the quantum key tree, the same
/// ones the Node Manager and htnwallet make for the same words, so a restore
/// anywhere finds the same coins. Low indexes first: the Manager's restore
/// looks through the first 3,000 keys.

/// What a wallet starts with, per chain, and how it grows.
const kQuantumPoolStart = 50;
const kQuantumPoolStep = 50;

/// Top the pool up when fewer than this many addresses are left unused.
const kQuantumPoolLowWater = 20;

/// Never go past what a Manager restore looks through (indexes 0..2999).
const kQuantumPoolMax = 3000;

String quantumAddressName(AddressType type, int index) =>
    type == AddressType.quantumReceive
        ? 'Quantum receive $index'
        : 'Quantum change $index';

/// Makes the pool addresses for one chain from public-key hashes.
List<WalletAddress> quantumPoolAddresses({
  required AddressType type,
  required int startIndex,
  required List<Uint8List> publicKeyHashes,
  required AddressPrefix prefix,
}) {
  if (!type.isQuantum) throw ArgumentError('Not a quantum-safe type');
  return [
    for (var n = 0; n < publicKeyHashes.length; n++)
      WalletAddress(
        index: startIndex + n,
        type: type,
        name: quantumAddressName(type, startIndex + n),
        address: Address.pubKeyHashMLDSA44(
          prefix: prefix,
          hash: publicKeyHashes[n],
        ),
        used: false,
      ),
  ];
}

/// Makes sure the wallet has a quantum-safe pool with room left, creating or
/// topping it up. Needs the wallet unlocked. Returns how many addresses were
/// added (0 when the pool was already healthy). Safe to call again and again.
Future<int> ensureQuantumPool({
  required WalletAuthNotifier auth,
  required WalletAddressNotifier addresses,
  required HoosatNetwork network,
}) async {
  if (!auth.canUseQuantum) {
    throw StateError('This wallet cannot hold quantum-safe coins');
  }
  final prefix = addressPrefixForNetwork(network);
  var added = 0;
  for (final type in const [
    AddressType.quantumReceive,
    AddressType.quantumChange,
  ]) {
    final isReceive = type == AddressType.quantumReceive;
    final size = isReceive
        ? addresses.quantumReceivePoolSize
        : addresses.quantumChangePoolSize;
    final unused =
        isReceive ? addresses.quantumReceiveUnused : addresses.quantumChangeUnused;
    final int want;
    if (size == 0) {
      want = kQuantumPoolStart;
    } else if (unused < kQuantumPoolLowWater) {
      want = kQuantumPoolStep;
    } else {
      continue;
    }
    final count = size + want > kQuantumPoolMax ? kQuantumPoolMax - size : want;
    if (count <= 0) continue;
    final hashes = await auth.quantumPublicKeyHashes(
      chain: type.chain,
      startIndex: size,
      count: count,
    );
    final made = quantumPoolAddresses(
      type: type,
      startIndex: size,
      publicKeyHashes: hashes,
      prefix: prefix,
    );
    await addresses.addQuantumPool(made);
    added += made.length;
  }
  return added;
}

/// How many unused quantum-safe addresses must follow the last used one before
/// the search stops (the same idea as the standard address gap).
const kQuantumDiscoveryGap = 50;

/// Builds the pool for a wallet that is being set up (the box is still empty).
///
/// A NEW wallet just gets the starting pool. An IMPORTED one is searched for
/// funds: [usedAmong] says which of a batch of addresses have been used (funds
/// now, or any history), and the search runs on in batches of
/// [kQuantumPoolStep] until [kQuantumDiscoveryGap] unused addresses follow the
/// last used one (never past [kQuantumPoolMax]). Every address up to the last
/// used one is marked used, so an address that has been spent from is not handed
/// out for receiving again (a fresh address per payment keeps payments
/// unlinkable).
Future<List<WalletAddress>> buildQuantumPoolForSetup({
  required WalletAuthNotifier auth,
  required HoosatNetwork network,
  Future<Set<String>> Function(List<String> addresses)? usedAmong,
  void Function(int checked)? onProgress,
}) async {
  if (!auth.canUseQuantum) {
    throw StateError('This wallet cannot hold quantum-safe coins');
  }
  final prefix = addressPrefixForNetwork(network);
  final result = <WalletAddress>[];
  var checked = 0;
  for (final type in const [
    AddressType.quantumReceive,
    AddressType.quantumChange,
  ]) {
    var size = 0;
    var lastUsed = -1;
    final chain = <WalletAddress>[];
    while (size < kQuantumPoolMax) {
      final count = size + kQuantumPoolStep > kQuantumPoolMax
          ? kQuantumPoolMax - size
          : kQuantumPoolStep;
      final hashes = await auth.quantumPublicKeyHashes(
        chain: type.chain,
        startIndex: size,
        count: count,
      );
      final batch = quantumPoolAddresses(
        type: type,
        startIndex: size,
        publicKeyHashes: hashes,
        prefix: prefix,
      );
      chain.addAll(batch);
      size += count;
      checked += count;
      onProgress?.call(checked);
      if (usedAmong == null) break; // a new wallet: the starting pool is enough
      final used = await usedAmong([for (final a in batch) a.encoded]);
      for (final a in batch) {
        if (used.contains(a.encoded) && a.index > lastUsed) lastUsed = a.index;
      }
      if (size - 1 - lastUsed >= kQuantumDiscoveryGap) break;
    }
    result.addAll([
      for (final a in chain) a.copyWith(used: a.index <= lastUsed),
    ]);
  }
  return result;
}
