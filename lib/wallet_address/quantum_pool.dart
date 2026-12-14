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
