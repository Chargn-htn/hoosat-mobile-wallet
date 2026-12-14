import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_providers.dart';
import '../l10n/app_localizations.dart';
import 'account_display_name_provider.dart';
import 'wallet_address.dart';

/// What a Send "From" choice (or an account) is called, so standard and
/// quantum-safe money are always told apart:
///  * "Main (standard)" / "Main (quantum-safe)"
///  * "Savings (standard)" / "Savings (quantum-safe)" for named accounts.
/// A wallet with no quantum-safe addresses just says "Main".
String scopeDisplayName({
  required WidgetRef ref,
  required AppLocalizations l10n,
  required WalletAddress address,
}) {
  final main = ref.watch(mainAddressProvider);
  final mainQ = ref.watch(mainQuantumAddressProvider);
  final enc = address.encoded;
  if (enc == main) {
    return mainQ == null ? l10n.mainAccountLabel : l10n.scopeMainStandard;
  }
  if (mainQ != null && enc == mainQ) return l10n.scopeMainQuantum;
  final label = ref.watch(accountLabelProvider(enc));
  final name = label ?? address.name;
  final hasPool = mainQ != null;
  if (!hasPool) return name;
  return address.type.isQuantum
      ? l10n.scopeAccountQuantum(name)
      : l10n.scopeAccountStandard(name);
}
