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
Future<Map<String, String>> routeUpgrade({
  required Iterable<Utxo> coins,
  required Set<String> standardAccountAddresses,
  required String mainDestination,
  required Future<String?> Function(String standardAccountAddress)
      quantumAccountFor,
}) async {
  final routes = <String, String?>{};
  final result = <String, String>{};
  for (final u in coins) {
    String? dest;
    if (standardAccountAddresses.contains(u.address)) {
      dest = routes[u.address];
      if (!routes.containsKey(u.address)) {
        dest = await quantumAccountFor(u.address);
        routes[u.address] = dest;
      }
    } else {
      dest = mainDestination;
    }
    if (dest != null) result[coinKey(u)] = dest;
  }
  return result;
}
