import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_providers.dart';
import 'quantum_auto_setup.dart';

/// "Show standard addresses first" (Settings, Advanced): the person prefers
/// standard addresses. It is remembered per wallet, and it is the same flag the
/// "Advanced: create a standard wallet" choice sets, so it also stops the
/// app from setting up quantum-safe addresses in the background. Pressing
/// Upgrade later is an explicit choice and clears it.
final standardFirstProvider = StateProvider.autoDispose<bool>((ref) {
  final wid = ref.watch(walletProvider.select((w) => w.wid));
  return quantumOptedOut(ref.watch(settingsRepositoryProvider), wid);
});

/// Saves the choice and updates the screens that watch it.
Future<void> setStandardFirst(WidgetRef ref, bool value) async {
  final wid = ref.read(walletProvider).wid;
  await setQuantumOptOut(ref.read(settingsRepositoryProvider), wid, value);
  ref.read(standardFirstProvider.notifier).state = value;
}
