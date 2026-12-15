import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoosat_mobile/wallet_address/wallet_address_providers.dart';
import 'package:hoosat_mobile/wallet_address/standard_first.dart';
import 'package:hive/hive.dart';
import 'package:hoosat_mobile/database/boxes.dart';
import 'package:hoosat_mobile/database/database.dart';
import 'package:hoosat_mobile/hoosat/hoosat.dart';
import 'package:hoosat_mobile/util/vault.dart';
import 'package:hoosat_mobile/wallet/wallet_types.dart';
import 'package:hoosat_mobile/wallet/wallet_vault.dart';
import 'package:hoosat_mobile/wallet_address/quantum_pool.dart';
import 'package:hoosat_mobile/wallet_address/wallet_address.dart';
import 'package:hoosat_mobile/wallet_address/wallet_address_notifier.dart';
import 'package:hoosat_mobile/wallet_auth/wallet_auth_notifier.dart';
import 'package:hoosat_mobile/wallet_auth/wallet_auth_types.dart';

class _MemVault extends Vault {
  _MemVault(this.data);
  final Map<String, String> data;
  @override
  Future<String?> get(String key, {String? defaultValue}) async =>
      data[key] ?? defaultValue;
  @override
  Future<void> set(String key, String? value) async {
    if (value == null) {
      data.remove(key);
    } else {
      data[key] = value;
    }
  }
}

// The public "abandon ... about" test phrase: seed + Go's addresses.
final _vectors = (jsonDecode(File(
            'test/hoosat/quantum/go_vectors_public_test_phrase.json')
        .readAsStringSync()) as List)
    .cast<Map<String, dynamic>>();
final _seedHex = _vectors.first['BIP39Seed'] as String;

Future<WalletAuthNotifier> _auth({
  bool passphrase = false,
  WalletKind kind = const WalletKind.localHdSchnorr(),
}) async {
  final vault = WalletVault('w1', _MemVault({}));
  await vault.vault.set('kaspium_seed_key#w1', _seedHex);
  return WalletAuthNotifier(
    vault,
    WalletAuth(
      wallet: WalletInfo(
        name: 't',
        wid: 'w1',
        kind: kind,
        usesBip39Passphrase: passphrase,
        mainnetPublicKey: HdWallet.hdPublicKeyFromSeed(
            hexToBytes(_seedHex),
            networkType: networkTypeForNetwork(HoosatNetwork.mainnet)),
      ),
      isLocked: false,
    ),
  );
}

void main() {
  late Directory dir;
  late TypedBox<WalletAddress> box;
  late WalletAuthNotifier auth;
  late WalletAddressNotifier notifier;
  late ProviderContainer container;

  Future<void> settle(WalletAddressNotifier n) async {
    var last = -1, steady = 0;
    for (var i = 0; i < 600 && steady < 8; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 25));
      final now = n.allAddresses.length;
      steady = (now == last && now >= 60) ? steady + 1 : 0;
      last = now;
    }
  }

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('qrecv');
    Hive.init(dir.path);
    if (!Hive.isAdapterRegistered(walletAddressAdapter.typeId)) {
      Hive.registerAdapter(walletAddressAdapter);
    }
    box = TypedBox<WalletAddress>(await Hive.openBox<WalletAddress>('a'));
    auth = await _auth();
    notifier = WalletAddressNotifier(
      addressBox: box,
      addressGenerator: auth.addressGenerator(HoosatNetwork.mainnet),
      addressNameCallback: (t, i) => 'x $i',
    );
    await settle(notifier);
    container = ProviderContainer(overrides: [
      addressNotifierProvider.overrideWith((ref) => notifier),
      standardFirstProvider.overrideWith((ref) => false),
    ]);
    // the screen holds these open while it is showing; do the same here
    container.listen(addressNotifierProvider, (_, __) {});
    container.listen(shownReceiveAddressProvider, (_, __) {});
  });
  tearDown(() async {
    container.dispose();
    await Hive.deleteFromDisk();
    await dir.delete(recursive: true);
  });

  test('no quantum pool: the receive screen shows the standard address as before',
      () {
    expect(container.read(quantumReceiveAddressProvider), isNull);
    final shown = container.read(shownReceiveAddressProvider);
    expect(shown.type, AddressType.receive);
    expect(shown.encoded, notifier.receiveAddress.encoded);
  });

  test('with a pool: quantum-safe by default, standard on request, and back',
      () async {
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    final quantum = notifier.quantumReceiveAddress!;
    final shown = container.read(shownReceiveAddressProvider);
    expect(shown.type, AddressType.quantumReceive);
    expect(shown.encoded, quantum.encoded);
    expect(shown.encoded.startsWith('hoosat:q'), isTrue);

    container.read(receiveUseStandardProvider.notifier).state = true;
    final std = container.read(shownReceiveAddressProvider);
    expect(std.type, AddressType.receive);
    expect(std.encoded == quantum.encoded, isFalse);

    container.read(receiveUseStandardProvider.notifier).state = false;
    expect(container.read(shownReceiveAddressProvider).encoded, quantum.encoded);
  });

  test('"Show standard addresses first": opens on the standard address, switch gives quantum',
      () async {
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    final quantum = notifier.quantumReceiveAddress!;
    // the person turned the setting on
    container.read(standardFirstProvider.notifier).state = true;
    final shown = container.read(shownReceiveAddressProvider);
    expect(shown.type, AddressType.receive);
    expect(shown.encoded, notifier.receiveAddress.encoded);
    expect(shown.encoded == quantum.encoded, isFalse);
    // the quantum-safe address is still one tap away on the same screen
    container.read(receiveUseStandardProvider.notifier).state = false;
    expect(container.read(shownReceiveAddressProvider).encoded, quantum.encoded);
    // and turning the setting off again goes back to quantum-safe first
    container.read(standardFirstProvider.notifier).state = false;
    expect(container.read(receiveUseStandardProvider), isFalse);
    expect(container.read(shownReceiveAddressProvider).encoded, quantum.encoded);
  });

  test('once the shown quantum address is used, the next one is shown', () async {
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    final first = container.read(shownReceiveAddressProvider);
    await notifier.markUsed([first.encoded]);
    final second = container.read(shownReceiveAddressProvider);
    expect(second.encoded == first.encoded, isFalse);
    expect(second.index, first.index + 1);
  });

  test('the switch resets: a fresh screen opens on the quantum-safe address',
      () async {
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    container.read(receiveUseStandardProvider.notifier).state = true;
    expect(container.read(receiveUseStandardProvider), isTrue);
    // a new screen = a new notifier over the same stored addresses
    final reopened = WalletAddressNotifier(
      addressBox: box,
      addressGenerator: auth.addressGenerator(HoosatNetwork.mainnet),
      addressNameCallback: (t, i) => 'x $i',
    );
    await settle(reopened);
    final fresh = ProviderContainer(overrides: [
      addressNotifierProvider.overrideWith((ref) => reopened),
      standardFirstProvider.overrideWith((ref) => false),
    ]);
    fresh.listen(addressNotifierProvider, (_, __) {});
    fresh.listen(shownReceiveAddressProvider, (_, __) {});
    addTearDown(fresh.dispose);
    expect(fresh.read(receiveUseStandardProvider), isFalse);
    expect(fresh.read(shownReceiveAddressProvider).type,
        AddressType.quantumReceive);
  });
}
