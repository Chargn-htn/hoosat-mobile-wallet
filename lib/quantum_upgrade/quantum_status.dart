import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_providers.dart';
import '../hoosat/hoosat.dart';
import '../l10n/app_localizations.dart';
import 'upgrade_plan.dart';

/// Where a wallet stands on quantum safety, for the home card and the upgrade
/// dialog.
enum QuantumStatusKind {
  /// This wallet can never hold quantum-safe coins (passphrase, view-only,
  /// legacy). See [QuantumStatus.blockedReason].
  unavailable,

  /// It could, but it has no quantum-safe addresses yet.
  notEnabled,

  /// It has a quantum-safe address and still holds coins on standard ones.
  hasStandardCoins,

  /// It has a quantum-safe address and nothing worth moving is left on a
  /// standard one.
  allSafe,
}

class QuantumStatus {
  final QuantumStatusKind kind;

  /// 'passphrase', 'viewOnly' or 'legacy' when [kind] is unavailable.
  final String? blockedReason;

  /// Coins on standard addresses that are worth moving, and their total.
  final int standardCoins;
  final BigInt standardTotal;

  /// Coins already on quantum-safe addresses, and their total.
  final int quantumCoins;
  final BigInt quantumTotal;

  QuantumStatus({
    required this.kind,
    this.blockedReason,
    this.standardCoins = 0,
    BigInt? standardTotal,
    this.quantumCoins = 0,
    BigInt? quantumTotal,
  })  : standardTotal = standardTotal ?? BigInt.zero,
        quantumTotal = quantumTotal ?? BigInt.zero;

  /// The home card shows when there is something for the person to do.
  bool get offersUpgrade =>
      kind == QuantumStatusKind.notEnabled ||
      kind == QuantumStatusKind.hasStandardCoins;
}

/// Works out the status from plain facts (so it can be tested without a wallet).
QuantumStatus computeQuantumStatus({
  required bool canUseQuantum,
  required String? blockedReason,
  required bool hasPool,
  required Iterable<Utxo> coins,
  Set<String> skipAddresses = const {},
}) {
  if (!canUseQuantum) {
    return QuantumStatus(
      kind: QuantumStatusKind.unavailable,
      blockedReason: blockedReason,
    );
  }
  var standardCoins = 0, quantumCoins = 0;
  var standardTotal = BigInt.zero, quantumTotal = BigInt.zero;
  for (final u in coins) {
    if (isClassicCoin(u)) {
      if (isWorthMoving(u) && !skipAddresses.contains(u.address)) {
        standardCoins++;
        standardTotal += u.utxoEntry.amount;
      }
    } else {
      quantumCoins++;
      quantumTotal += u.utxoEntry.amount;
    }
  }
  final kind = !hasPool
      ? QuantumStatusKind.notEnabled
      : standardCoins > 0
          ? QuantumStatusKind.hasStandardCoins
          : QuantumStatusKind.allSafe;
  return QuantumStatus(
    kind: kind,
    standardCoins: standardCoins,
    standardTotal: standardTotal,
    quantumCoins: quantumCoins,
    quantumTotal: quantumTotal,
  );
}

final quantumStatusProvider = Provider.autoDispose<QuantumStatus>((ref) {
  // rebuild when the wallet changes (lock state, kind) and when coins/pool change
  ref.watch(walletAuthProvider);
  final auth = ref.watch(walletAuthProvider.notifier);
  final hasPool =
      ref.watch(addressNotifierProvider.select((n) => n.hasQuantum));
  final coins = ref.watch(liveUtxosProvider);
  return computeQuantumStatus(
    canUseQuantum: auth.canUseQuantum,
    blockedReason: auth.quantumBlockedReason,
    hasPool: hasPool,
    coins: coins,
  );
});

/// Why a wallet cannot be upgraded, in words for the screen.
String quantumBlockedText(AppLocalizations l10n, String? reason) {
  switch (reason) {
    case 'passphrase':
      return l10n.upgradeQuantumBlockedPassphrase;
    case 'viewOnly':
      return l10n.upgradeQuantumBlockedViewOnly;
    default:
      return l10n.upgradeQuantumBlockedLegacy;
  }
}
