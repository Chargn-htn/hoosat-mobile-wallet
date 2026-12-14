import 'dart:async';

import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_providers.dart';
import '../settings/settings_repository.dart';
import 'quantum_discovery.dart';

String _optOutKey(String wid) => '_kQuantumOptOut#$wid';

/// "Advanced: create a standard wallet" is remembered per wallet, so the app
/// never quietly adds quantum-safe addresses to a wallet whose owner chose not
/// to have them. Pressing Upgrade later is an explicit choice and clears it.
bool quantumOptedOut(SettingsRepository repository, String wid) =>
    repository.box.tryGet<bool>(_optOutKey(wid)) ?? false;

Future<void> setQuantumOptOut(
  SettingsRepository repository,
  String wid,
  bool value,
) =>
    repository.box.set<bool>(_optOutKey(wid), value);

/// A wallet that CAN hold quantum-safe coins but has no quantum-safe addresses
/// yet (a restore whose setup could not reach the node, a wallet from before
/// this feature) is set up quietly in the background, together with a search
/// for funds already on them, as soon as it is unlocked. Retries a few times:
/// the node connection may drop for a moment. Skips wallets that opted out.
final quantumAutoSetupProvider = Provider.autoDispose<void>((ref) {
  var running = false;
  var attempts = 0;
  Timer? retry;

  Future<void> run() async {
    if (running) return;
    final wallet = ref.read(walletProvider);
    final auth = ref.read(walletAuthProvider.notifier);
    final notifier = ref.read(addressNotifierProvider);
    if (notifier.hasQuantum || !auth.canUseQuantum || auth.walletIsLocked) {
      return;
    }
    if (quantumOptedOut(ref.read(settingsRepositoryProvider), wallet.wid)) {
      return;
    }
    running = true;
    try {
      await enableQuantumWithDiscovery(
        auth: auth,
        addresses: notifier,
        network: ref.read(networkProvider),
        // read fresh: the node client is rebuilt now and then, and one captured
        // earlier may already be closed
        client: ref.read(hoosatClientProvider),
        api: ref.read(HoosatApiServiceProvider),
        tries: 1,
      );
      attempts = 0;
    } catch (_) {
      if (++attempts <= 6) {
        retry?.cancel();
        retry = Timer(const Duration(seconds: 20), run);
      }
    } finally {
      running = false;
    }
  }

  ref.listen(
    walletAuthProvider.select((a) => a.isLocked),
    (_, __) => run(),
    fireImmediately: true,
  );
  ref.onDispose(() => retry?.cancel());
});
