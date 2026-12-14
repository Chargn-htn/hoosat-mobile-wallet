import '../hoosat/hoosat.dart';
import '../hoosat/quantum/quantum_signing.dart';

/// Moving coins from standard (classic) addresses to the wallet's own
/// quantum-safe address: what to move, and in which transactions.
///
/// The rules this file keeps:
///  * only coins on a CLASSIC address are ever moved (a quantum-safe coin is
///    already where it should be, and moving one is never an "upgrade");
///  * a coin worth no more than the fee to move it is left where it is;
///  * what to move is decided ONCE, up front, as a fixed set of coins. Later
///    rounds only ever finish that set: an "about X HTN" upgrade must not
///    quietly grow into a bigger one because the amount is looked at again.

/// Coins per transaction. A classic input is small (66-byte signature), so the
/// same 84 the wallet already merges with fit well inside the mass limit.
const kUpgradeChunk = 84;

String coinKey(Utxo u) => '${u.outpoint.transactionId}:${u.outpoint.index}';

bool isClassicCoin(Utxo u) {
  try {
    return !isQuantumAddress(Address.decodeAddress(u.address));
  } catch (_) {
    return false; // an address we cannot read is never moved
  }
}

/// A coin is worth moving only if it is worth more than a few times the fee it
/// costs (one input's fee); smaller ones would cost almost what they carry.
bool isWorthMoving(Utxo u) => u.utxoEntry.amount > kFeePerInput * BigInt.from(3);

/// What the person asked to upgrade.
sealed class UpgradeSelection {
  const UpgradeSelection();

  /// Every classic coin in the wallet.
  const factory UpgradeSelection.all() = UpgradeAll;

  /// About this many sompi: whole coins, smallest first, until the total reaches it.
  const factory UpgradeSelection.amount(BigInt sompi) = UpgradeAmount;

  /// Exactly these coins (by [coinKey]).
  const factory UpgradeSelection.coins(Set<String> keys) = UpgradeCoins;
}

class UpgradeAll extends UpgradeSelection {
  const UpgradeAll();
}

class UpgradeAmount extends UpgradeSelection {
  final BigInt sompi;
  const UpgradeAmount(this.sompi);
}

class UpgradeCoins extends UpgradeSelection {
  final Set<String> keys;
  const UpgradeCoins(this.keys);
}

class UpgradeTarget {
  /// The coins to move, by key, decided once.
  final Set<String> keys;

  /// Their total, in sompi.
  final BigInt total;

  /// Classic coins left alone because they are too small to be worth moving.
  final int tooSmall;

  const UpgradeTarget(this.keys, this.total, this.tooSmall);

  int get count => keys.length;
  bool get isEmpty => keys.isEmpty;

  /// Every chosen coin going to the one [destination] (a wallet with no accounts).
  Map<String, String> toDestination(String destination) =>
      {for (final k in keys) k: destination};
}

/// Decides, once, which coins an upgrade will move.
UpgradeTarget chooseUpgradeTarget(
  Iterable<Utxo> coins,
  UpgradeSelection selection, {
  Set<String> skipAddresses = const {},
}) {
  // Money set aside in a named account stays in that account (as for Move to
  // Main): [skipAddresses] are the account addresses, never touched here.
  final classic = coins
      .where((u) => isClassicCoin(u) && !skipAddresses.contains(u.address))
      .toList();
  final movable = classic.where(isWorthMoving).toList();
  final tooSmall = classic.length - movable.length;

  List<Utxo> chosen;
  switch (selection) {
    case UpgradeAll():
      chosen = movable;
    case UpgradeAmount(:final sompi):
      final byValue = [...movable]
        ..sort((a, b) => a.utxoEntry.amount.compareTo(b.utxoEntry.amount));
      chosen = [];
      var sum = BigInt.zero;
      for (final u in byValue) {
        if (sum >= sompi) break;
        chosen.add(u);
        sum += u.utxoEntry.amount;
      }
    case UpgradeCoins(:final keys):
      chosen = movable.where((u) => keys.contains(coinKey(u))).toList();
  }
  final total = chosen.fold(BigInt.zero, (s, u) => s + u.utxoEntry.amount);
  return UpgradeTarget({for (final u in chosen) coinKey(u)}, total, tooSmall);
}

/// The transactions for one round: the target coins that exist and are old
/// enough, largest first, grouped by where they go, in chunks of at most
/// [kUpgradeChunk]. [destinations] says, for every chosen coin (by [coinKey]),
/// which of the wallet's own quantum-safe addresses it moves to: Main's coins
/// go to Main (quantum-safe), an account's coins to that account's own
/// quantum-safe account. No chunk carries a quantum-safe coin.
/// Returns (destination, coins) pairs, one per transaction.
List<(String, List<Utxo>)> planUpgradeRound({
  required Iterable<Utxo> spendable,
  required Map<String, String> destinations,
  int chunkSize = kUpgradeChunk,
}) {
  final byDestination = <String, List<Utxo>>{};
  for (final u in spendable) {
    final d = destinations[coinKey(u)];
    if (d == null || !isClassicCoin(u)) continue;
    byDestination.putIfAbsent(d, () => []).add(u);
  }
  final plan = <(String, List<Utxo>)>[];
  for (final entry in byDestination.entries) {
    final coins = entry.value
      ..sort((a, b) => b.utxoEntry.amount.compareTo(a.utxoEntry.amount));
    for (var i = 0; i < coins.length; i += chunkSize) {
      plan.add((
        entry.key,
        coins.sublist(i, i + chunkSize > coins.length ? coins.length : i + chunkSize),
      ));
    }
  }
  return plan;
}
