import 'dart:typed_data';

import 'dart:io';

import 'package:hive/hive.dart';
import 'package:hoosat_mobile/database/boxes/generic_box.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoosat_mobile/hoosat/hoosat.dart';
import 'package:hoosat_mobile/quantum_upgrade/quantum_routing.dart';
import 'package:hoosat_mobile/quantum_upgrade/upgrade_plan.dart';
import 'package:hoosat_mobile/settings/wallet_accounts.dart';
import 'package:hoosat_mobile/settings/settings_repository.dart';
import 'package:hoosat_mobile/wallet_balance/main_balance.dart';

String _std(int n) => Address.publicKey(
        prefix: AddressPrefix.hoosat, publicKey: Uint8List(32)..[0] = n)
    .encoded;
String _q(int n) => Address.pubKeyHashMLDSA44(
        prefix: AddressPrefix.hoosat, hash: Uint8List(32)..[0] = n)
    .encoded;

int _n = 0;
Utxo coin(String address, int sompi) => Utxo(
      address: address,
      outpoint: Outpoint(
          transactionId: (++_n).toRadixString(16).padLeft(64, '0'), index: 0),
      utxoEntry: UtxoEntry(
        amount: BigInt.from(sompi),
        scriptPublicKey: ScriptPublicKey(scriptPublicKey: Uint8List(0), version: 0),
        blockDaaScore: BigInt.zero,
        isCoinbase: false,
      ),
    );

void main() {
  final mainStd = _std(1), acctStd = _std(2), mainQ = _q(1), acctQ = _q(2), freeQ = _q(3);
  final accounts = {acctStd, acctQ};
  final coins = [
    coin(mainStd, 100000000),
    coin(_std(9), 200000000), // another standard address: counts as Main (standard)
    coin(acctStd, 300000000),
    coin(mainQ, 400000000),
    coin(freeQ, 500000000), // a quantum-safe address that is not an account
    coin(acctQ, 600000000),
  ];
  List<Utxo> from(String? f) => spendableForFrom(coins,
      fromAddress: f,
      mainAddress: mainStd,
      accountAddresses: accounts,
      mainQuantumAddress: mainQ);
  BigInt total(List<Utxo> l) => l.fold(BigInt.zero, (s, u) => s + u.utxoEntry.amount);

  test('Any is everything', () => expect(from(null).length, 6));

  test('Main (standard) = standard coins outside accounts, no quantum-safe coin',
      () {
    final l = from(mainStd);
    expect(total(l), BigInt.from(300000000));
    expect(l.any((u) => isQuantumAddressString(u.address)), isFalse);
  });

  test('Main (quantum-safe) = quantum-safe coins outside accounts', () {
    final l = from(mainQ);
    expect(total(l), BigInt.from(900000000));
    expect(l.every((u) => isQuantumAddressString(u.address)), isTrue);
    expect(l.any((u) => u.address == acctQ), isFalse);
  });

  test('an account is only its own address, of either kind', () {
    expect(total(from(acctStd)), BigInt.from(300000000));
    expect(total(from(acctQ)), BigInt.from(600000000));
  });

  test('the four scopes add up to Any', () {
    final sum = total(from(mainStd)) +
        total(from(mainQ)) +
        total(from(acctStd)) +
        total(from(acctQ));
    expect(sum, total(from(null)));
  });

  test('without a quantum-safe pool nothing changes for Main', () {
    final l = spendableForFrom(coins,
        fromAddress: mainStd, mainAddress: mainStd, accountAddresses: accounts);
    expect(l.length, 2);
  });

  group('routing an upgrade', () {
    test('Main coins go to Main (quantum-safe); an account to its same-named one',
        () async {
      final a = coin(mainStd, 100000000);
      final b = coin(_std(9), 100000000);
      final c = coin(acctStd, 100000000);
      final asked = <String>[];
      final routes = await routeUpgrade(
        coins: [a, b, c],
        standardAccountAddresses: {acctStd},
        mainDestination: () async => mainQ,
        quantumAccountFor: (addr) async {
          asked.add(addr);
          return acctQ;
        },
      );
      expect(routes[coinKey(a)], mainQ);
      expect(routes[coinKey(b)], mainQ);
      expect(routes[coinKey(c)], acctQ);
      expect(asked, [acctStd], reason: 'asked once per account, not per coin');
    });


    test('Main\'s address is asked for AFTER the accounts are made (emulator bug)',
        () async {
      // the next free quantum-safe address, taken by each new account
      var nextFree = 2;
      String take() => _q(nextFree++);
      final a = coin(mainStd, 100000000);
      final c = coin(acctStd, 100000000);
      final routes = await routeUpgrade(
        coins: [a, c],
        standardAccountAddresses: {acctStd},
        // Main's address is whatever is next free when it is asked for
        mainDestination: () async => _q(nextFree),
        quantumAccountFor: (addr) async => take(),
      );
      expect(routes[coinKey(c)], _q(2), reason: 'the account took 2');
      expect(routes[coinKey(a)], _q(3), reason: 'Main got the NEXT free one');
      expect(routes[coinKey(a)] == routes[coinKey(c)], isFalse);
    });

    test('Main and an account can never end up on the same address', () async {
      final a = coin(mainStd, 100000000);
      final c = coin(acctStd, 100000000);
      final routes = await routeUpgrade(
        coins: [a, c],
        standardAccountAddresses: {acctStd},
        mainDestination: () async => acctQ, // a broken allocator
        quantumAccountFor: (addr) async => acctQ,
      );
      expect(routes.containsKey(coinKey(a)), isFalse,
          reason: 'Main coins stay put rather than land in the account');
      expect(routes[coinKey(c)], acctQ);
    });

    test('an account whose quantum-safe twin cannot be made is left alone', () async {
      final c = coin(acctStd, 100000000);
      final routes = await routeUpgrade(
        coins: [c],
        standardAccountAddresses: {acctStd},
        mainDestination: () async => mainQ,
        quantumAccountFor: (addr) async => null,
      );
      expect(routes, isEmpty);
    });
  });

  group('account names and limits per kind', () {
    late Directory dir;
    late SettingsRepository repo;
    setUp(() async {
      dir = await Directory.systemTemp.createTemp('qscopes');
      Hive.init(dir.path);
      repo = SettingsRepository(GenericBox(await Hive.openBox('qscopes')));
    });
    tearDown(() async {
      await Hive.deleteFromDisk();
      await dir.delete(recursive: true);
    });

    test('the same name is allowed once in each list', () async {
      final n = WalletAccountsStateNotifier(repo, walletId: 'w');
      await n.addAccount(address: acctStd, label: 'Savings');
      await n.addAccount(address: acctQ, label: 'Savings');
      expect(n.state.accounts.length, 2);
      await expectLater(n.addAccount(address: _std(7), label: 'savings'),
          throwsA(isA<AccountLabelException>()));
      await expectLater(n.addAccount(address: _q(7), label: 'SAVINGS'),
          throwsA(isA<AccountLabelException>()));
    });

    test('the active limit counts each kind on its own', () async {
      final n = WalletAccountsStateNotifier(repo, walletId: 'w');
      for (var i = 0; i < maxActiveAdditionalAccounts; i++) {
        await n.addAccount(address: _std(10 + i), label: 'S$i');
      }
      await expectLater(n.addAccount(address: _std(60), label: 'extra'),
          throwsA(isA<AccountLimitException>()));
      // quantum-safe accounts still have their own room
      await n.addAccount(address: _q(10), label: 'S0');
      expect(n.state.accounts.length, maxActiveAdditionalAccounts + 1);
    });
  });
}
