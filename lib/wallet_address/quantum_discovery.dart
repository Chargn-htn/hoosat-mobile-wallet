import 'package:fixnum/fixnum.dart';

import '../hoosat/hoosat.dart';
import '../wallet_auth/wallet_auth_notifier.dart';
import 'quantum_pool.dart';
import 'wallet_address_notifier.dart';

/// Which of [addresses] have been used: they hold funds now (the node's
/// balances), or the explorer shows any history for them (best effort: a testnet
/// has no explorer, and an address that was funded and emptied is only found
/// that way).
Future<Set<String>> quantumUsedAmong(
  HoosatClient client,
  HoosatApiService? api,
  List<String> addresses,
) async {
  final used = <String>{};
  final entries = await client.getBalancesByAddresses(addresses);
  for (final e in entries) {
    if (e.balance > Int64.ZERO) used.add(e.address);
  }
  if (api != null) {
    for (final a in addresses) {
      if (used.contains(a)) continue;
      try {
        if (await api.getTxCountForAddress(a, retryCount: 1) > 0) used.add(a);
      } catch (_) {}
    }
  }
  return used;
}

/// Makes the wallet's quantum-safe pool AND looks for funds already on it
/// (restoring, or a setup that could not reach the node the first time). Tries
/// a few times: a node connection can drop for a moment.
Future<void> enableQuantumWithDiscovery({
  required WalletAuthNotifier auth,
  required WalletAddressNotifier addresses,
  required HoosatNetwork network,
  required HoosatClient client,
  HoosatApiService? api,
  void Function(int checked)? onProgress,
  int tries = 3,
  Duration retryDelay = const Duration(seconds: 3),
}) async {
  Object? last;
  for (var i = 0; i < tries; i++) {
    try {
      final pool = await buildQuantumPoolForSetup(
        auth: auth,
        network: network,
        usedAmong: (a) => quantumUsedAmong(client, api, a),
        onProgress: onProgress,
      );
      await addresses.addQuantumPool(pool);
      return;
    } catch (e) {
      last = e;
      await Future<void>.delayed(retryDelay);
    }
  }
  throw last ?? StateError('Could not set up the quantum-safe addresses');
}
