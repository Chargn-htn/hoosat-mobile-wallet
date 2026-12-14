import '../hoosat/hoosat.dart';
import 'upgrade_plan.dart';

/// Decides where every chosen coin goes. The wallet keeps standard and
/// quantum-safe money apart in two lists, so an upgrade keeps the same shape:
///  * coins in Main (standard) go to Main (quantum-safe);
///  * coins in a standard ACCOUNT go to the quantum-safe account with the same
///    name ([quantumAccountFor] finds it, or makes it the first time).
/// Returns coin key -> destination (one of the wallet's own quantum-safe
/// addresses). A coin whose account has no quantum-safe counterpart that can be
/// made is left out, so it simply stays where it is.
///
/// Order matters: the accounts are resolved FIRST, and only then is
/// [mainDestination] asked for Main's address. Making a quantum-safe account
/// uses up the next free quantum-safe address, so asking for Main's address
/// first could hand Main's coins the very address a new account then takes
/// (seen on the emulator: Main's money ended up inside the new account).
Future<Map<String, String>> routeUpgrade({
  required Iterable<Utxo> coins,
  required Set<String> standardAccountAddresses,
  required Future<String?> Function() mainDestination,
  required Future<String?> Function(String standardAccountAddress)
      quantumAccountFor,
}) async {
  final coinList = coins.toList();
  // 1. every standard account that has a chosen coin gets its quantum-safe twin
  final accountDestination = <String, String?>{};
  for (final u in coinList) {
    if (standardAccountAddresses.contains(u.address) &&
        !accountDestination.containsKey(u.address)) {
      accountDestination[u.address] = await quantumAccountFor(u.address);
    }
  }
  // 2. only now Main's own address
  final needsMain =
      coinList.any((u) => !standardAccountAddresses.contains(u.address));
  var main = needsMain ? await mainDestination() : null;
  // Main's money must never share an address with an account's.
  if (main != null && accountDestination.values.contains(main)) main = null;

  final result = <String, String>{};
  for (final u in coinList) {
    final String? dest = standardAccountAddresses.contains(u.address)
        ? accountDestination[u.address]
        : main;
    if (dest != null) result[coinKey(u)] = dest;
  }
  return result;
}
