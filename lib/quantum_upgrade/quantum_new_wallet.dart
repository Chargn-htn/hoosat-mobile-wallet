import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Set by the "Advanced: create a standard wallet" button on the first screen:
/// the NEXT new wallet is made without quantum-safe addresses. Everything else
/// (new wallets by default, imported wallets) is quantum-safe where it can be.
/// The setup reads it once and clears it.
final createStandardWalletProvider = StateProvider<bool>((ref) => false);
