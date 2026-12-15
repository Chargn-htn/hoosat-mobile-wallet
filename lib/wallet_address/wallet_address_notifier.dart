import 'package:fast_immutable_collections/fast_immutable_collections.dart';

import '../database/boxes.dart';
import '../hoosat/hoosat.dart';
import '../settings/address_settings.dart';
import '../util/safe_change_notifier.dart';
import 'wallet_address.dart';
import 'wallet_address_aware.dart';
import 'wallet_address_manager.dart';

class WalletAddressNotifier extends SafeChangeNotifier
    implements WalletAddressAware {
  late final WalletAddressManager _receive;
  late final WalletAddressManager _change;

  /// Quantum-safe (ML-DSA-44) pool: public data only (addresses), created while
  /// the wallet is unlocked because ML-DSA keys cannot be derived from a kpub.
  late final WalletAddressManager _quantumReceive;
  late final WalletAddressManager _quantumChange;

  final TypedBox<WalletAddress> _walletAddressBox;
  final HdAddressGenerator addressGenerator;
  final AddressNameCallback addressNameCallback;

  late final defaultReceiveAddress = WalletAddress(
    index: 0,
    type: AddressType.receive,
    name: addressNameCallback(AddressType.receive, 0),
    address: addressGenerator.mainAddress,
    used: false,
  );

  WalletAddress get receiveAddress =>
      _receive.nextUnusedAddress ??
      _receive.lastUsedAddress ??
      defaultReceiveAddress;
  WalletAddress get selected => receiveAddress;

  WalletAddress? getReceiveAddressWithIndex(int index) =>
      _receive.addressAtIndex(index);
  WalletAddress? getChangeAddressWithIndex(int index) =>
      _change.addressAtIndex(index);

  IList<WalletAddress> get receiveAddresses => _receive.activeAddresses
      .addAll(receiveAddress.used ? const [] : [receiveAddress]);
  IList<WalletAddress> get changeAddresses => _change.activeAddresses;

  int get lastUsedReceiveIndex => _receive.lastUsedIndex;
  int get lastUsedChangeIndex => _change.lastUsedIndex;

  IList<String> get allAddresses {
    final addresses = IList(_receive.allAddresses
        .followedBy(_change.allAddresses)
        .followedBy(_quantumReceive.allAddresses)
        .followedBy(_quantumChange.allAddresses));
    if (addresses.isEmpty) {
      return IList([defaultReceiveAddress.encoded]);
    }
    return addresses;
  }

  IList<String> get activeAddresses => IList(
        _receive.activeAddresses
            .followedBy(_change.activeAddresses)
            .followedBy(_quantumReceive.activeAddresses)
            .followedBy(_quantumChange.activeAddresses)
            .map((e) => e.encoded),
      );

  // ---------------------------------------------------------------- quantum

  /// True once the quantum-safe pool exists (the wallet is quantum-enabled).
  bool get hasQuantum =>
      _quantumReceive.allAddresses.isNotEmpty &&
      _quantumChange.allAddresses.isNotEmpty;

  int get quantumReceivePoolSize => _quantumReceive.allAddresses.length;
  int get quantumChangePoolSize => _quantumChange.allAddresses.length;

  /// The quantum-safe address to receive on: the first one not yet used (a
  /// fresh address for every payment keeps payments unlinkable; that is a
  /// privacy habit, not a safety need: ML-DSA keys stay quantum-safe when an
  /// address is used again). Null when there is no pool.
  WalletAddress? get quantumReceiveAddress =>
      _quantumReceive.nextUnusedAddress ?? _quantumReceive.lastUsedAddress;

  /// The quantum-safe address change goes to: the first unused change address.
  WalletAddress? get quantumChangeAddress =>
      _quantumChange.nextUnusedAddress ?? _quantumChange.lastUsedAddress;

  /// How many pool addresses are left unused on each chain (to know when to
  /// top the pool up the next time the wallet is unlocked).
  int get quantumReceiveUnused =>
      _quantumReceive.allAddresses.length - (_quantumReceive.lastUsedIndex + 1);
  int get quantumChangeUnused =>
      _quantumChange.allAddresses.length - (_quantumChange.lastUsedIndex + 1);

  /// Where an address sits in the key tree for the quantum-safe keys:
  /// (chain, index) = m/<chain>/<index>, or null when it is not a pool address.
  (int, int)? quantumPathOf(String address) {
    final r = _quantumReceive.indexOfAddress(address);
    if (r != null) return (0, r);
    final c = _quantumChange.indexOfAddress(address);
    if (c != null) return (1, c);
    return null;
  }

  WalletAddress? quantumReceiveAddressAt(int index) =>
      _quantumReceive.addressAtIndex(index);
  WalletAddress? quantumChangeAddressAt(int index) =>
      _quantumChange.addressAtIndex(index);

  IList<WalletAddress> get quantumReceiveAddresses =>
      _quantumReceive.activeAddresses;
  IList<WalletAddress> get quantumChangeAddresses =>
      _quantumChange.activeAddresses;

  /// Pool addresses not yet known to be used, nearest first: the ones whose
  /// history is worth checking (a payment may have arrived and been spent while
  /// the app was closed). Limited to [window] per chain.
  Iterable<WalletAddress> quantumPendingAddresses({int window = 20}) sync* {
    for (final m in [_quantumReceive, _quantumChange]) {
      var n = 0;
      for (var i = m.nextUnusedIndex; n < window; i++, n++) {
        final a = m.addressAtIndex(i);
        if (a == null) break;
        if (!a.used) yield a;
      }
    }
  }

  /// Takes the next unused quantum-safe address for a new quantum-safe ACCOUNT
  /// and marks it used, so Main's receive rotation moves on. Index 0 stands for
  /// Main (quantum-safe) and is never taken. Null when the pool has no room.
  Future<WalletAddress?> takeQuantumAccountAddress() async {
    // Skip the address Main (quantum-safe) is showing right now: it may already
    // be on a screen or shared, and a late payment to it must stay Main's.
    var i = _quantumReceive.nextUnusedIndex + 1;
    if (i < 1) i = 1;
    final a = _quantumReceive.addressAtIndex(i);
    if (a == null) return null;
    await markUsed([a.encoded]);
    return a;
  }

  bool containsQuantumAddress(String address) =>
      quantumPathOf(address) != null;

  /// Adds pool addresses (public data). Existing ones keep their used flag.
  Future<void> addQuantumPool(Iterable<WalletAddress> addresses) async {
    for (final a in addresses) {
      if (!a.type.isQuantum) {
        throw ArgumentError('Not a quantum-safe address type: ${a.type}');
      }
      final existing = a.type == AddressType.quantumReceive
          ? _quantumReceive.addressAtIndex(a.index)
          : _quantumChange.addressAtIndex(a.index);
      if (existing != null && existing.encoded == a.encoded) continue;
      if (existing != null) {
        throw StateError('Pool address ${a.type} #${a.index} would change');
      }
      await _addAddress(a);
    }
    notifyListeners();
  }

  Future<WalletAddress> get nextChangeAddress async {
    final index = _change.nextUnusedIndex;

    final walletAddress = await _getWalletAddress(
      index: index,
      type: AddressType.change,
    );
    return walletAddress;
  }

  /// The address change (from a send) or a compound result should go to,
  /// for the given [mode].
  ///
  /// keepPerAddress returns [fromAddress] itself when one was given (the
  /// specific account the user chose to send from), so spending from e.g.
  /// "test20" leaves the change on "test20" rather than draining it
  /// elsewhere -- matching what "Keep Balances On Each Address" actually
  /// promises. Falls back to the wallet's main address when no specific
  /// source address is known (e.g. the "Any" source option), same as
  /// before this fix.
  Future<WalletAddress> changeAddressFor(
    ChangeAddressMode mode, {
    WalletAddress? fromAddress,
  }) async {
    // The wallet keeps standard and quantum-safe money apart, so change stays
    // on the side the money came from: standard coins' change stays standard,
    // quantum-safe coins' change stays quantum-safe (spending a quantum-safe
    // coin must never leave change on a standard address: the HTND 2.19.1
    // trap). "Any" can mix both, so its change goes quantum-safe.
    final from = fromAddress;
    final fromQuantum = from != null && from.type.isQuantum;
    final isMainQuantum =
        fromQuantum && from.type == AddressType.quantumReceive && from.index == 0;
    if (mode == ChangeAddressMode.keepPerAddress) {
      if (from == null) return quantumChangeAddress ?? defaultReceiveAddress;
      if (isMainQuantum) return quantumChangeAddress ?? from;
      return from; // Main (standard), or an account of either kind: its own
    }
    if (from == null ? hasQuantum : fromQuantum) {
      final quantumChange = quantumChangeAddress;
      if (quantumChange != null) return quantumChange;
    }
    return nextChangeAddress;
  }

  Future<WalletAddress> _getWalletAddress({
    required int index,
    required AddressType type,
  }) async {
    if (type.isQuantum) {
      throw StateError('Quantum-safe addresses come from the pool only');
    }
    final cached = switch (type) {
      AddressType.receive => _receive.addressAtIndex(index),
      AddressType.change => _change.addressAtIndex(index),
      _ => null,
    };
    if (cached != null) {
      return cached;
    }

    final address = await addressGenerator.addressAtIndex(
      typeIndex: type.index,
      index: index,
    );
    final walletAddress = WalletAddress(
      index: index,
      type: type,
      address: address,
      name: addressNameCallback(type, index),
      used: false,
    );
    return walletAddress;
  }

  WalletAddressNotifier({
    required TypedBox<WalletAddress> addressBox,
    required this.addressGenerator,
    required this.addressNameCallback,
  }) : _walletAddressBox = addressBox {
    final addresses = _walletAddressBox.getAll();
    final bufferSize = 30;

    _receive = WalletAddressManager(
      type: AddressType.receive,
      bufferSize: bufferSize,
      addresses: addresses.values,
    );
    if (!_receive.containsAddress(defaultReceiveAddress.encoded)) {
      _receive.updateAddress(defaultReceiveAddress);
    }

    _change = WalletAddressManager(
      type: AddressType.change,
      bufferSize: bufferSize,
      addresses: addresses.values,
    );
    // No look-ahead buffer: pool addresses cannot be made on demand.
    _quantumReceive = WalletAddressManager(
      type: AddressType.quantumReceive,
      bufferSize: 0,
      addresses: addresses.values,
    );
    _quantumChange = WalletAddressManager(
      type: AddressType.quantumChange,
      bufferSize: 0,
      addresses: addresses.values,
    );

    fillMissingAddresses();
  }

  bool containsAddress(String address) {
    return containsReceiveAddress(address) ||
        containsChangeAddress(address) ||
        containsQuantumAddress(address);
  }

  bool containsReceiveAddress(String address) {
    return indexOfReceiveAddress(address) != null;
  }

  bool containsChangeAddress(String address) {
    return indexOfChangeAddress(address) != null;
  }

  int? indexOfReceiveAddress(String address) =>
      _receive.indexOfAddress(address);

  int? indexOfChangeAddress(String address) => _change.indexOfAddress(address);

  bool isAddressSelected(WalletAddress address) {
    return address.type == AddressType.receive &&
        address.index == selected.index;
  }

  String? nameForAddress(String address) {
    return _receive.nameForAddress(address) ??
        _change.nameForAddress(address) ??
        _quantumReceive.nameForAddress(address) ??
        _quantumChange.nameForAddress(address);
  }

  Future<void> _addAddress(WalletAddress address) async {
    switch (address.type) {
      case AddressType.receive:
        _receive.updateAddress(address);
        break;
      case AddressType.change:
        _change.updateAddress(address);
        break;
      case AddressType.quantumReceive:
        _quantumReceive.updateAddress(address);
        break;
      case AddressType.quantumChange:
        _quantumChange.updateAddress(address);
        break;
    }

    return _walletAddressBox.set(address.key, address);
  }

  Future<void> addNewReceiveAddress() => markUsed([receiveAddress.encoded]);

  Future<void> addAddress(WalletAddress address) async {
    await _addAddress(address);

    fillMissingAddresses();

    notifyListeners();
  }

  Future<void> addAddresses(Iterable<WalletAddress> addresses) async {
    if (addresses.isEmpty) {
      return;
    }

    for (final address in addresses) {
      await _addAddress(address);
    }

    fillMissingAddresses();

    notifyListeners();
  }

  String? keyForAddress(String address) {
    final receiveIndex = indexOfReceiveAddress(address);
    if (receiveIndex != null) {
      return WalletAddress.keyForAddressAtIndex(
        receiveIndex,
        type: AddressType.receive,
      );
    }
    final changeIndex = indexOfChangeAddress(address);
    if (changeIndex != null) {
      return WalletAddress.keyForAddressAtIndex(
        changeIndex,
        type: AddressType.change,
      );
    }
    return null;
  }

  // Change to updateAddress
  Future<void> changeAddressName(WalletAddress address, String name) async {
    address = address.copyWith(name: name);
    switch (address.type) {
      case AddressType.receive:
        _receive.updateAddress(address);
        break;
      case AddressType.change:
        _change.updateAddress(address);
        break;
      case AddressType.quantumReceive:
        _quantumReceive.updateAddress(address);
        break;
      case AddressType.quantumChange:
        _quantumChange.updateAddress(address);
        break;
    }

    await _walletAddressBox.set(address.key, address);

    notifyListeners();
  }

  Future<void> fillMissingAddresses() async {
    bool updated = false;
    for (final index in _receive.missingAddresses) {
      final address = await _getWalletAddress(
        index: index,
        type: AddressType.receive,
      );
      _receive.updateAddress(address);
      await _walletAddressBox.set(address.key, address);
      updated = true;
    }

    for (final index in _change.missingAddresses) {
      final address = await _getWalletAddress(
        index: index,
        type: AddressType.change,
      );
      _change.updateAddress(address);
      await _walletAddressBox.set(address.key, address);
      updated = true;
    }

    if (updated) {
      notifyListeners();
    }
  }

  WalletAddress? getAddress(String address) =>
      _receive.getAddress(address) ??
      _change.getAddress(address) ??
      _quantumReceive.getAddress(address) ??
      _quantumChange.getAddress(address);

  Future<void> markUsed(Iterable<String> addresses) async {
    if (addresses.isEmpty) {
      return;
    }

    for (final address in addresses) {
      final wa = getAddress(address);
      if (wa == null || wa.used) {
        continue;
      }
      await _addAddress(wa.copyWith(used: true));
    }
    fillMissingAddresses();
    notifyListeners();
  }
}
