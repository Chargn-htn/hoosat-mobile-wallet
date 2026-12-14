import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_providers.dart';
import '../hoosat/hoosat.dart';
import '../transactions/recent_outpoints_provider.dart';
import 'upgrade_plan.dart' show isClassicCoin;
import 'upgrade_runner.dart';

/// The real wallet behind [QuantumUpgradeEnv]. [alive] says whether the screen
/// that started the job is still open; once it is not, nothing here touches the
/// wallet any more.
class WalletQuantumUpgradeEnv implements QuantumUpgradeEnv {
  WalletQuantumUpgradeEnv(this.ref, {required this.alive});
  final WidgetRef ref;
  final bool Function() alive;

  @override
  List<Utxo> allCoins() => alive() ? ref.read(liveUtxosProvider) : const [];

  @override
  List<Utxo> spendableCoins() =>
      alive() ? ref.read(spendableUtxosProvider) : const [];

  @override
  bool coinListIsFresh() {
    if (!alive()) return true;
    final held = ref.read(heldBackCoinsProvider.notifier).active();
    if (held.isEmpty) return true;
    return !ref.read(utxoListProvider).any((u) => held
        .contains(outpointKey(u.outpoint.transactionId, u.outpoint.index)));
  }

  @override
  BigInt score() =>
      alive() ? ref.read(lastKnownVirtualDaaScoreProvider) : BigInt.zero;

  @override
  double daaPerSecond() =>
      alive() ? ref.read(daaRateProvider) : kDefaultDaaPerSecond;

  @override
  bool get walletLocked => alive() && ref.read(walletAuthProvider).isLocked;

  /// The first quantum-safe address not used yet (empty when the wallet has no
  /// pool, which the runner refuses).
  @override
  String quantumDestination() =>
      ref.read(addressNotifierProvider).quantumReceiveAddress?.encoded ?? '';

  @override
  bool isOwnQuantumAddress(String address) =>
      address.isNotEmpty &&
      ref.read(addressNotifierProvider).containsQuantumAddress(address);

  @override
  Future<void> sendChunk(String destination, List<Utxo> chunk) async {
    if (!alive()) throw Exception('stopped');
    // Defence in depth (the runner already filters): only classic coins move.
    if (!chunk.every(isClassicCoin)) {
      throw StateError('A quantum-safe coin can not be part of an upgrade');
    }
    final prefix = ref.read(addressPrefixProvider);
    final to = Address.tryParse(destination, expectedPrefix: prefix);
    if (to == null) {
      throw Exception('Could not read the address $destination');
    }
    // Belt and braces: never build a transaction to anything but one of this
    // wallet's own quantum-safe pool addresses.
    if (!isOwnQuantumAddress(destination)) {
      throw StateError('The destination is not a quantum-safe address of this wallet');
    }
    ref.read(recentOutpointsProvider.notifier).addAll([
      for (final u in chunk) (u.outpoint, u.address, u.utxoEntry.amount.toInt()),
    ]);
    final walletService = ref.read(walletServiceProvider);
    final tx = walletService.createCompoundTx(
      compoundAddress: to,
      spendableUtxos: chunk,
      feePerInput: kFeePerInput,
    );
    await walletService.sendTransaction(tx.tx);
    if (alive()) ref.invalidate(pendingTxsProvider);
  }

  @override
  Future<void> refreshCoins() async {
    if (!alive()) return;
    final addresses = ref.read(allAddressesProvider);
    await ref.read(balanceNotifierProvider).refresh(addresses, force: true);
    if (!alive()) return;
    final utxoNotifier = ref.read(utxoNotifierProvider);
    await utxoNotifier.refresh(addresses: addresses, force: true);
    if (utxoNotifier.lastRefreshFailed) {
      throw StateError('The node did not answer.');
    }
  }

  @override
  DateTime now() => DateTime.now();

  @override
  Future<void> pause(Duration d) => Future<void>.delayed(d);
}
