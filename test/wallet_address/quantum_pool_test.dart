import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:hoosat_mobile/database/boxes.dart';
import 'package:hoosat_mobile/database/database.dart';
import 'package:hoosat_mobile/hoosat/hoosat.dart';
import 'package:hoosat_mobile/hoosat/quantum/quantum_keys.dart';
import 'package:hoosat_mobile/hoosat/quantum/quantum_signing.dart';
import 'package:hoosat_mobile/util/vault.dart';
import 'package:hoosat_mobile/wallet/wallet_types.dart';
import 'package:hoosat_mobile/wallet/wallet_vault.dart';
import 'package:hoosat_mobile/settings/address_settings/address_settings_types.dart';
import 'package:hoosat_mobile/wallet_address/quantum_pool.dart';
import 'package:hoosat_mobile/wallet_address/wallet_address.dart';
import 'package:hoosat_mobile/wallet_address/wallet_address_notifier.dart';
import 'package:hoosat_mobile/wallet_auth/wallet_auth_notifier.dart';
import 'package:hoosat_mobile/wallet_auth/wallet_auth_types.dart';
import 'package:hoosat_mobile/wallet_signer/wallet_signer.dart';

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
  group('setup pool', setupPoolTests);
  late Directory dir;
  late TypedBox<WalletAddress> box;
  late WalletAuthNotifier auth;
  late WalletAddressNotifier notifier;

  // The notifier fills its classic look-ahead in the background when it is
  // made; let that finish before a test goes on (or the box is closed).
  Future<WalletAddressNotifier> makeNotifier() async {
    final n = WalletAddressNotifier(
      addressBox: box,
      addressGenerator: auth.addressGenerator(HoosatNetwork.mainnet),
      addressNameCallback: (t, i) => 'x $i',
    );
    // wait until the background fill stops adding addresses (the machine may be
    // busy running other tests, so look for a steady count, not a fixed time)
    var last = -1, steady = 0;
    for (var i = 0; i < 600 && steady < 8; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 25));
      final now = n.allAddresses.length;
      steady = (now == last && now >= 60) ? steady + 1 : 0;
      last = now;
    }
    return n;
  }

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('qpool');
    Hive.init(dir.path);
    if (!Hive.isAdapterRegistered(walletAddressAdapter.typeId)) {
      Hive.registerAdapter(walletAddressAdapter);
    }
    box = TypedBox<WalletAddress>(await Hive.openBox<WalletAddress>('a'));
    auth = await _auth();
    notifier = await makeNotifier();
  });
  tearDown(() async {
    await Hive.deleteFromDisk();
    await dir.delete(recursive: true);
  });

  group('who may hold quantum-safe coins', () {
    test('a normal seed wallet can', () async {
      expect(auth.canUseQuantum, isTrue);
      expect(auth.quantumBlockedReason, isNull);
    });
    test('a passphrase (25th word) wallet cannot, and says why', () async {
      final a = await _auth(passphrase: true);
      expect(a.canUseQuantum, isFalse);
      expect(a.quantumBlockedReason, 'passphrase');
      expect(
          () => a.quantumPublicKeyHashes(chain: 0, startIndex: 0, count: 1),
          throwsStateError);
      expect(
          () => ensureQuantumPool(
              auth: a, addresses: notifier, network: HoosatNetwork.mainnet),
          throwsStateError);
      expect(notifier.hasQuantum, isFalse);
    });
    test('a view-only wallet cannot', () async {
      final a = await _auth(kind: const WalletKind.localHdSchnorr(viewOnly: true));
      expect(a.canUseQuantum, isFalse);
      expect(a.quantumBlockedReason, 'viewOnly');
    });
    test('a legacy (KDX) wallet cannot', () async {
      final a = await _auth(kind: const WalletKind.localHdLegacy(mainPubKey: 'ab'));
      expect(a.canUseQuantum, isFalse);
      expect(a.quantumBlockedReason, 'legacy');
    });
  });

  test('a new pool matches Go: the same words give the same addresses', () async {
    expect(notifier.hasQuantum, isFalse);
    final added = await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    expect(added, 2 * kQuantumPoolStart);
    expect(notifier.hasQuantum, isTrue);
    expect(notifier.quantumReceivePoolSize, kQuantumPoolStart);
    expect(notifier.quantumChangePoolSize, kQuantumPoolStart);
    var checked = 0;
    for (final v in _vectors) {
      final parts = (v['Path'] as String).split('/');
      final chain = int.parse(parts[1]), index = int.parse(parts[2]);
      if (index >= kQuantumPoolStart) continue;
      final wa = chain == 0
          ? notifier.quantumReceiveAddressAt(index)
          : notifier.quantumChangeAddressAt(index);
      expect(wa!.encoded, v['Address'], reason: 'm/$chain/$index');
      expect(notifier.quantumPathOf(wa.encoded), (chain, index));
      checked++;
    }
    expect(checked >= 4, isTrue);
  });

  test('the pool is public data: it survives a restart and is not remade',
      () async {
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    final first = notifier.quantumReceiveAddress!.encoded;
    final again = await makeNotifier(); // as after closing and reopening the app
    expect(again.hasQuantum, isTrue);
    expect(again.quantumReceiveAddress!.encoded, first);
    expect(await ensureQuantumPool(
        auth: auth, addresses: again, network: HoosatNetwork.mainnet), 0);
  });

  test('every pool address is known to the wallet (balances, signing, names)',
      () async {
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    final a = notifier.quantumReceiveAddress!;
    expect(notifier.containsAddress(a.encoded), isTrue);
    expect(notifier.getAddress(a.encoded)!.type, AddressType.quantumReceive);
    expect(notifier.nameForAddress(a.encoded), 'Quantum receive 0');
    expect(notifier.allAddresses.contains(a.encoded), isTrue);
    // classic lookups do not claim it
    expect(notifier.indexOfReceiveAddress(a.encoded), isNull);
    expect(notifier.indexOfChangeAddress(a.encoded), isNull);
    // and the classic main address is untouched
    expect(notifier.receiveAddress.type, AddressType.receive);
  });

  test('a used address is never handed out again; the next one is', () async {
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    final a0 = notifier.quantumReceiveAddress!;
    expect(a0.index, 0);
    await notifier.markUsed([a0.encoded]);
    expect(notifier.quantumReceiveAddress!.index, 1);
    expect(notifier.quantumReceiveAddress!.encoded == a0.encoded, isFalse);
    // activeAddresses (what balances look at) now include the used one
    expect(notifier.activeAddresses.contains(a0.encoded), isTrue);
  });

  test('the pool tops up when it runs low, never past 3,000, never changes',
      () async {
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    final before = notifier.quantumReceivePoolSize;
    // not low yet: nothing happens
    expect(await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet), 0);
    // use 40 of 50 receive addresses: 10 unused < low-water 20
    final all = [
      for (var i = 0; i < 40; i++) notifier.quantumReceiveAddressAt(i)!.encoded
    ];
    await notifier.markUsed(all);
    expect(notifier.quantumReceiveUnused, 10);
    final added = await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    expect(added, kQuantumPoolStep, reason: 'only the receive chain was low');
    expect(notifier.quantumReceivePoolSize, before + kQuantumPoolStep);
    expect(notifier.quantumChangePoolSize, kQuantumPoolStart);
    // the new addresses continue the same tree (index 50 = m/0/50)
    final kp = deriveQuantumKeyPair(hexToBytes(_seedHex), 0, 50);
    expect(
        notifier.quantumReceiveAddressAt(50)!.address.scriptAddress(),
        kp.publicKeyHash);
  });

  test('a pool address may never be silently replaced', () async {
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    final real = notifier.quantumReceiveAddressAt(3)!;
    final fake = real.copyWith(
        address: Address.pubKeyHashMLDSA44(
            prefix: AddressPrefix.hoosat, hash: Uint8List(32)));
    expect(() => notifier.addQuantumPool([fake]), throwsStateError);
    expect(() => notifier.addQuantumPool([real.copyWith(type: AddressType.receive)]),
        throwsArgumentError);
  });

  test('WalletSigner signs quantum inputs with the key of the pool address',
      () async {
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    final signer = WalletSigner(notifier, auth);
    final addr = notifier.quantumReceiveAddressAt(2)!.address;
    expect(await signer.canSignForAddress(addr), isTrue);
    final msg = Uint8List.fromList(List.generate(32, (i) => i * 3));
    final r = await signer.signManyQuantum([msg, msg], addr);
    expect(r.signatures.length, 2);
    expect(r.publicKey.length, kMlDsa44PublicKeySize);
    for (final s in r.signatures) {
      expect(verifyMlDsa44(r.publicKey, msg, s), isTrue);
    }
    expect(quantumPublicKeyHash(r.publicKey), addr.scriptAddress());
    // an address that is not in the pool is refused
    final stranger = Address.pubKeyHashMLDSA44(
        prefix: AddressPrefix.hoosat, hash: Uint8List(32));
    expect(() => signer.signManyQuantum([msg], stranger), throwsException);
  });

  test('change stays on the side the money came from (standard / quantum-safe / Any)',
      () async {
    final plain = await notifier.changeAddressFor(ChangeAddressMode.keepPerAddress);
    expect(plain.type, AddressType.receive, reason: 'no pool: unchanged');
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    // Main (standard): its own, standard
    final mainStd = await notifier.changeAddressFor(ChangeAddressMode.keepPerAddress,
        fromAddress: notifier.defaultReceiveAddress);
    expect(mainStd.type, AddressType.receive);
    // Main (quantum-safe) is stood for by quantum address 0
    final mainQ = notifier.quantumReceiveAddressAt(0)!;
    final q = await notifier.changeAddressFor(ChangeAddressMode.keepPerAddress,
        fromAddress: mainQ);
    expect(q.type, AddressType.quantumChange);
    // a quantum-safe ACCOUNT keeps its own change
    final qAcct = notifier.quantumReceiveAddressAt(3)!;
    final kept = await notifier.changeAddressFor(ChangeAddressMode.keepPerAddress,
        fromAddress: qAcct);
    expect(kept.encoded, qAcct.encoded);
    // a standard account keeps its own change
    final acct = notifier.getReceiveAddressWithIndex(5)!;
    final keptStd = await notifier.changeAddressFor(
        ChangeAddressMode.keepPerAddress, fromAddress: acct);
    expect(keptStd.encoded, acct.encoded);
    // Any (mixed): quantum-safe change
    final any = await notifier.changeAddressFor(ChangeAddressMode.keepPerAddress);
    expect(any.type, AddressType.quantumChange);
    // the "private" mode follows the same sides
    expect((await notifier.changeAddressFor(ChangeAddressMode.private,
            fromAddress: mainQ)).type,
        AddressType.quantumChange);
    expect((await notifier.changeAddressFor(ChangeAddressMode.private,
            fromAddress: notifier.defaultReceiveAddress)).type,
        AddressType.change);
    expect((await notifier.changeAddressFor(ChangeAddressMode.private)).type,
        AddressType.quantumChange);
  });

  test('a half-made pool (receive chain only) does not count as quantum-enabled',
      () async {
    final hashes = await auth.quantumPublicKeyHashes(chain: 0, startIndex: 0, count: 3);
    await notifier.addQuantumPool(quantumPoolAddresses(
        type: AddressType.quantumReceive,
        startIndex: 0,
        publicKeyHashes: hashes,
        prefix: AddressPrefix.hoosat));
    expect(notifier.hasQuantum, isFalse);
    // ensureQuantumPool completes the missing chain
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    expect(notifier.hasQuantum, isTrue);
    expect(notifier.quantumChangePoolSize, kQuantumPoolStart);
  });

  test('pending quantum addresses: the nearest unused ones, per chain', () async {
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    final p = notifier.quantumPendingAddresses(window: 5).toList();
    expect(p.length, 10);
    expect(p.where((a) => a.type == AddressType.quantumReceive).map((a) => a.index),
        [0, 1, 2, 3, 4]);
    await notifier.markUsed([notifier.quantumReceiveAddressAt(0)!.encoded]);
    final q = notifier.quantumPendingAddresses(window: 5).toList();
    expect(q.where((a) => a.type == AddressType.quantumReceive).map((a) => a.index),
        [1, 2, 3, 4, 5]);
  });

  test('a new quantum account never takes the address Main is showing', () async {
    await ensureQuantumPool(
        auth: auth, addresses: notifier, network: HoosatNetwork.mainnet);
    // index 0 stands for Main, so Main shows 0 until something is used
    final shown = notifier.quantumReceiveAddress!;
    expect(shown.index, 0);
    final account = await notifier.takeQuantumAccountAddress();
    expect(account, isNotNull);
    expect(account!.encoded, isNot(shown.encoded));
    expect(account.index, greaterThan(shown.index));
    // the address that was shown still belongs to Main (never an account's)
    expect(notifier.quantumPathOf(shown.encoded), isNotNull);
    expect(notifier.quantumReceiveAddress!.encoded, isNot(account.encoded));
    // a second account is different again
    final second = await notifier.takeQuantumAccountAddress();
    expect(second!.encoded, isNot(account.encoded));
    expect(second.encoded, isNot(shown.encoded));
  });

  test('WalletSigner refuses when the stored address does not match the seed key',
      () async {
    final bad = WalletAddress(
        index: 0,
        type: AddressType.quantumReceive,
        name: 'bad',
        address: Address.pubKeyHashMLDSA44(
            prefix: AddressPrefix.hoosat, hash: Uint8List(32)..[0] = 99),
        used: false);
    await notifier.addQuantumPool([bad]);
    final signer = WalletSigner(notifier, auth);
    final msg = Uint8List(32);
    await expectLater(
        signer.signManyQuantum([msg], bad.address), throwsStateError);
  });

  test('constants are consistent with the Manager restore range', () {
    expect(kQuantumPoolMax, 3000);
    expect(kQuantumPoolStart < kQuantumPoolMax, isTrue);
    expect(kQuantumPoolLowWater < kQuantumPoolStart, isTrue);
    expect(kMaxQuantumInputsPerTransaction, 20);
  });
}

// ---- the pool for a wallet being set up (new or imported) ------------------
void setupPoolTests() {
  late WalletAuthNotifier auth;
  setUp(() async => auth = await _auth());

  test('a new wallet gets the starting pool, nothing marked used', () async {
    final pool = await buildQuantumPoolForSetup(
        auth: auth, network: HoosatNetwork.mainnet);
    expect(pool.length, 2 * kQuantumPoolStart);
    expect(pool.every((a) => !a.used), isTrue);
    expect(pool.where((a) => a.type == AddressType.quantumReceive).length, 50);
  });

  test('an imported wallet with no funds stops after one batch per chain',
      () async {
    var calls = 0;
    final pool = await buildQuantumPoolForSetup(
        auth: auth,
        network: HoosatNetwork.mainnet,
        usedAmong: (a) async {
          calls++;
          return <String>{};
        });
    expect(pool.length, 2 * kQuantumPoolStart);
    expect(calls, 2, reason: 'one batch per chain; 50 unused meets the gap');
  });

  test('an imported wallet: funds at 3 and 60 keep the search going and mark up to 60 used',
      () async {
    // find the real addresses of m/0/3 and m/0/60 first
    final probe = await buildQuantumPoolForSetup(
        auth: auth,
        network: HoosatNetwork.mainnet,
        usedAmong: (a) async => <String>{});
    final recv = probe.where((a) => a.type == AddressType.quantumReceive).toList();
    // make a bigger pool by pretending index 60 is used (needs a second batch)
    final big = await buildQuantumPoolForSetup(
        auth: auth,
        network: HoosatNetwork.mainnet,
        usedAmong: (addrs) async {
          // only the second batch can contain index 60, so build its address
          return {
            recv[3].encoded,
            ...addrs.where((a) => a.isNotEmpty && a == _addrAt(auth, 0, 60)),
          };
        });
    final r = big.where((a) => a.type == AddressType.quantumReceive).toList();
    expect(r.length >= 110, isTrue, reason: '60 used + 50 gap');
    expect(r.where((a) => a.index <= 60).every((a) => a.used), isTrue);
    expect(r.where((a) => a.index > 60).every((a) => !a.used), isTrue);
    final c = big.where((a) => a.type == AddressType.quantumChange).toList();
    expect(c.length, kQuantumPoolStart);
    expect(c.every((a) => !a.used), isTrue);
  });

  test('the search never goes past the 3,000 Manager range', () async {
    final pool = await buildQuantumPoolForSetup(
        auth: auth,
        network: HoosatNetwork.mainnet,
        // everything "used": the search would run forever without the cap
        usedAmong: (addrs) async => addrs.toSet());
    final r = pool.where((a) => a.type == AddressType.quantumReceive).toList();
    expect(r.length, kQuantumPoolMax);
    expect(r.last.index, kQuantumPoolMax - 1);
    expect(r.every((a) => a.used), isTrue);
  }, timeout: const Timeout(Duration(minutes: 5)));

  test('a passphrase wallet is refused', () async {
    final a = await _auth(passphrase: true);
    expect(() => buildQuantumPoolForSetup(auth: a, network: HoosatNetwork.mainnet),
        throwsStateError);
  });
}

String _addrAt(WalletAuthNotifier auth, int chain, int index) {
  // the same derivation the pool uses (computed directly from the seed)
  final kp = deriveQuantumKeyPair(hexToBytes(_seedHex), chain, index);
  return Address.pubKeyHashMLDSA44(
          prefix: AddressPrefix.hoosat, hash: kp.publicKeyHash)
      .encoded;
}
