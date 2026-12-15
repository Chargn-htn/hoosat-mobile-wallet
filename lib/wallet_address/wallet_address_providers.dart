import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_providers.dart';
import '../database/boxes.dart';
import '../hoosat/hoosat.dart';
import '../l10n/l10n.dart';
import '../settings/address_settings.dart';
import '../wallet/wallet_types.dart';
import 'wallet_address.dart';
import 'quantum_pool.dart';
import 'wallet_address_notifier.dart';
import 'standard_first.dart';

final addressBoxProvider = Provider.autoDispose
    .family<TypedBox<WalletAddress>, WalletInfo>((ref, wallet) {
  final db = ref.watch(dbProvider);
  final networkId = ref.watch(networkIdProvider);
  final repository = ref.watch(boxInfoRepositoryProvider);
  final boxInfo = repository.getBoxInfo(wallet.wid, networkId);
  final addressBoxKey = boxInfo.address.boxKey;
  return db.getTypedBox<WalletAddress>(addressBoxKey);
});

final addressNotifierProvider = ChangeNotifierProvider.autoDispose((ref) {
  final wallet = ref.watch(walletProvider);
  final network = ref.watch(networkProvider);

  final accountsBox = ref.watch(addressBoxProvider(wallet));
  final walletAuth = ref.watch(walletAuthProvider.notifier);

  final addressGenerator = walletAuth.addressGenerator(network);

  final notifier = WalletAddressNotifier(
    addressBox: accountsBox,
    addressGenerator: addressGenerator,
    addressNameCallback: (type, index) {
      // Kind of a hack but will do for now
      final l10n = l10nWrapper.l10n;
      if (l10n == null) {
        return type == AddressType.receive ? 'Receive $index' : 'Change $index';
      }
      return type == AddressType.receive
          ? l10n.receiveIndexParam('$index')
          : l10n.changeIndexParam('$index');
    },
  );

  ref.onDispose(() {
    notifier.disposed = true;
  });

  return notifier;
});

final addressMonitorProvider = Provider.autoDispose((ref) {
  ref.listen(lastBalanceChangesProvider, (_, next) {
    final addresses = next.where((_, balance) => balance != BigInt.zero).keys;
    final notifier = ref.read(addressNotifierProvider);
    notifier.markUsed(addresses).then((_) async {
      // Keep the quantum-safe pool ahead of use. Needs the unlocked wallet
      // (the keys come from the seed); if it is locked this is simply tried
      // again at the next payment.
      final auth = ref.read(walletAuthProvider.notifier);
      if (notifier.hasQuantum && auth.canUseQuantum && !auth.walletIsLocked) {
        try {
          await ensureQuantumPool(
            auth: auth,
            addresses: notifier,
            network: ref.read(networkProvider),
          );
        } catch (_) {}
      }
    });
  });

  ref.listen(
      addressNotifierProvider.select((value) => value.lastUsedReceiveIndex),
      (prev, next) async {
    if (prev == null) {
      return;
    }
    final addressNotifier = ref.read(addressNotifierProvider);
    final addresses = <String>{};
    for (int idx = prev + 1; idx < next; idx++) {
      final address = addressNotifier.getReceiveAddressWithIndex(idx);
      if (address != null && address.used == false) {
        addresses.add(address.encoded);
      }
    }
    if (addresses.isNotEmpty) {
      final txNotifier = ref.read(txNotifierProvider);
      await txNotifier.fetchNewTxsForAddresses(addresses);
    }
  });
  ref.listen(
      addressNotifierProvider.select((value) => value.lastUsedChangeIndex),
      (prev, next) async {
    if (prev == null) {
      return;
    }
    final addressNotifier = ref.read(addressNotifierProvider);
    final addresses = <String>{};
    for (int idx = prev + 1; idx < next; idx++) {
      final address = addressNotifier.getChangeAddressWithIndex(idx);
      if (address != null && address.used == false) {
        addresses.add(address.encoded);
      }
    }
    if (addresses.isNotEmpty) {
      final txNotifier = ref.read(txNotifierProvider);
      await txNotifier.fetchNewTxsForAddresses(addresses);
    }
  });

  return false;
});

final allAddressesProvider = Provider.autoDispose((ref) {
  return ref.watch(
    addressNotifierProvider.select((value) => value.allAddresses),
  );
});

final activeAddressesProvider = Provider.autoDispose((ref) {
  return ref.watch(
    addressNotifierProvider.select((value) => value.activeAddresses),
  );
});

final filteredAddressesOfTypeProvider =
    Provider.family.autoDispose<IList<WalletAddress>, AddressType>((ref, type) {
  final filter = ref.watch(addressFilterProvider);
  final balanceNotifier = ref.watch(balanceNotifierProvider);
  final addresses = ref.watch(
    addressNotifierProvider.select((value) => switch (type) {
          AddressType.receive => value.receiveAddresses,
          AddressType.change => value.changeAddresses,
          AddressType.quantumReceive => value.quantumReceiveAddresses,
          AddressType.quantumChange => value.quantumChangeAddresses,
        }),
  );
  if (filter == AddressFilter.nonZero) {
    return addresses
        .where((address) =>
            balanceNotifier.balanceForAddress(address.encoded) != Amount.zero)
        .toIList();
  }
  return addresses;
});

final receiveAddressProvider = Provider.autoDispose((ref) {
  return ref.watch(
    addressNotifierProvider.select((value) => value.receiveAddress),
  );
});

final selectedAddressProvider = StateProvider.autoDispose((ref) {
  return ref.read(receiveAddressProvider);
});

/// The person chose "use a standard address instead" on the receive screen.
/// Resets every time the screen closes: it opens on the quantum-safe address
/// when the wallet has one, unless the person turned on "Show standard
/// addresses first" in Settings.
final receiveUseStandardProvider =
    StateProvider.autoDispose<bool>((ref) => ref.watch(standardFirstProvider));

/// The wallet's quantum-safe address to receive on, or null when the wallet has
/// no quantum-safe pool.
final quantumReceiveAddressProvider = Provider.autoDispose<WalletAddress?>((ref) {
  return ref.watch(
    addressNotifierProvider.select((value) => value.quantumReceiveAddress),
  );
});

/// The address the receive screen (and its share card) shows: the quantum-safe
/// one unless there is none or the person asked for a standard address.
final shownReceiveAddressProvider = Provider.autoDispose<WalletAddress>((ref) {
  final standard = ref.watch(receiveUseStandardProvider);
  final quantum = ref.watch(quantumReceiveAddressProvider);
  if (!standard && quantum != null) return quantum;
  return ref.watch(selectedAddressProvider);
});
