import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_providers.dart';
import '../hoosat/hoosat.dart';
import '../hoosat/quantum/quantum_signing.dart';
import '../settings/wallet_accounts/wallet_accounts_providers.dart';
import '../wallet_address/wallet_address.dart';

/// The wallet's numbers all come from ONE place (the saved per-address
/// balances), so they always add up:
///   Total  = every address in this wallet
///   Account = the balance of its own address
///   Main   = Total minus the accounts   (everything not set aside in an account)
Amount mainBalanceOf(Amount total, Iterable<Amount> accountBalances) {
  var rest = total.raw;
  for (final a in accountBalances) {
    rest -= a.raw;
  }
  return Amount.raw(rest < BigInt.zero ? BigInt.zero : rest);
}

/// Is this address string a quantum-safe (ML-DSA-44) one?
bool isQuantumAddressString(String address) {
  try {
    return isQuantumAddress(Address.decodeAddress(address));
  } catch (_) {
    return false;
  }
}

/// Coins a send "From" choice may spend. A wallet keeps standard and
/// quantum-safe money apart, so there are TWO mains:
///  * Any              -> everything
///  * Main (standard)  -> standard coins NOT held by a named account
///  * Main (quantum)   -> quantum-safe coins NOT held by a named account
///  * account          -> only that account's address
/// [mainQuantumAddress] is the address that stands for Main (quantum-safe)
/// (the first quantum-safe address of the wallet); null when there is none.
List<Utxo> spendableForFrom(
  List<Utxo> utxos, {
  required String? fromAddress,
  required String mainAddress,
  required Set<String> accountAddresses,
  String? mainQuantumAddress,
}) {
  if (fromAddress == null) return utxos;
  if (fromAddress == mainAddress) {
    return utxos
        .where((u) =>
            !accountAddresses.contains(u.address) &&
            !isQuantumAddressString(u.address))
        .toList();
  }
  if (mainQuantumAddress != null && fromAddress == mainQuantumAddress) {
    return utxos
        .where((u) =>
            !accountAddresses.contains(u.address) &&
            isQuantumAddressString(u.address))
        .toList();
  }
  return utxos.where((u) => u.address == fromAddress).toList();
}

/// The wallet's main address (a provider of its own so tests can set it).
final mainAddressProvider = Provider.autoDispose<String>(
  (ref) => ref.watch(addressNotifierProvider).defaultReceiveAddress.encoded,
);

/// The address that stands for "Main (quantum-safe)": the wallet's first
/// quantum-safe address (m/0/0). Null when the wallet has no quantum-safe pool.
final mainQuantumAddressProvider = Provider.autoDispose<String?>((ref) {
  return ref.watch(addressNotifierProvider
      .select((n) => n.quantumReceiveAddressAt(0)?.encoded));
});

/// Addresses of the named accounts (active and archived) this wallet owns, of
/// both kinds (standard and quantum-safe).
final accountAddressesProvider = Provider.autoDispose<Set<String>>((ref) {
  final main = ref.watch(mainAddressProvider);
  final mainQ = ref.watch(mainQuantumAddressProvider);
  return {
    for (final a in ref.watch(activeAdditionalAccountsProvider)) a.address,
    for (final a in ref.watch(archivedAdditionalAccountsProvider)) a.address,
  }
    ..remove(main)
    ..remove(mainQ);
});

/// Main (standard): standard money not held by a standard account.
final mainBalanceProvider = Provider.autoDispose<Amount>((ref) {
  final notifier = ref.watch(balanceNotifierProvider);
  final accounts = ref.watch(accountAddressesProvider);
  var total = BigInt.zero;
  for (final a in ref.watch(allAddressesProvider)) {
    if (!isQuantumAddressString(a)) total += notifier.balanceForAddress(a).raw;
  }
  var rest = total;
  for (final a in accounts) {
    if (!isQuantumAddressString(a)) rest -= notifier.balanceForAddress(a).raw;
  }
  return Amount.raw(rest < BigInt.zero ? BigInt.zero : rest);
});

/// Main (quantum-safe): quantum-safe money not held by a quantum-safe account.
final mainQuantumBalanceProvider = Provider.autoDispose<Amount>((ref) {
  final notifier = ref.watch(balanceNotifierProvider);
  final accounts = ref.watch(accountAddressesProvider);
  var total = BigInt.zero;
  for (final a in ref.watch(allAddressesProvider)) {
    if (isQuantumAddressString(a)) total += notifier.balanceForAddress(a).raw;
  }
  var rest = total;
  for (final a in accounts) {
    if (isQuantumAddressString(a)) rest -= notifier.balanceForAddress(a).raw;
  }
  return Amount.raw(rest < BigInt.zero ? BigInt.zero : rest);
});

/// The balance behind a Send "From" choice (null = Any).
final fromBalanceProvider =
    Provider.autoDispose.family<Amount, WalletAddress?>((ref, from) {
  if (from == null) return ref.watch(totalBalanceProvider);
  final main = ref.watch(mainAddressProvider);
  if (from.encoded == main) return ref.watch(mainBalanceProvider);
  final mainQ = ref.watch(mainQuantumAddressProvider);
  if (mainQ != null && from.encoded == mainQ) {
    return ref.watch(mainQuantumBalanceProvider);
  }
  return ref.watch(balanceForAddressProvider(from.encoded));
});

/// How many coins a Send "From" scope holds in total -- ones still maturing
/// included -- so the wallet knows how many spare coins it already has.
final scopeCoinCountProvider =
    Provider.autoDispose.family<int, WalletAddress?>((ref, from) {
  return spendableForFrom(
    ref.watch(utxoListProvider),
    fromAddress: from?.encoded,
    mainAddress: ref.watch(mainAddressProvider),
    accountAddresses: ref.watch(accountAddressesProvider),
    mainQuantumAddress: ref.watch(mainQuantumAddressProvider),
  ).length;
});
