import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoosat_mobile/hoosat/hoosat.dart';
import 'package:hoosat_mobile/quantum_upgrade/upgrade_plan.dart';
import 'package:hoosat_mobile/quantum_upgrade/upgrade_runner.dart';

final _classicA = Address.publicKey(
        prefix: AddressPrefix.hoosatTest, publicKey: Uint8List(32)..[0] = 1)
    .encoded;
final _classicB = Address.publicKey(
        prefix: AddressPrefix.hoosatTest, publicKey: Uint8List(32)..[0] = 2)
    .encoded;
final _quantumMain = Address.pubKeyHashMLDSA44(
        prefix: AddressPrefix.hoosatTest, hash: Uint8List(32)..[0] = 9)
    .encoded;
final _quantumOther = Address.pubKeyHashMLDSA44(
        prefix: AddressPrefix.hoosatTest, hash: Uint8List(32)..[0] = 8)
    .encoded;

BigInt hoo(num n) => BigInt.from((n * 100000000).round());

int _n = 0;
Utxo coin(String address, BigInt amount, {int daa = 0}) => Utxo(
      address: address,
      outpoint: Outpoint(
          transactionId: (++_n).toRadixString(16).padLeft(64, '0'), index: 0),
      utxoEntry: UtxoEntry(
        amount: amount,
        scriptPublicKey:
            ScriptPublicKey(scriptPublicKey: Uint8List(0), version: 0),
        blockDaaScore: BigInt.from(daa),
        isCoinbase: false,
      ),
    );

/// A pretend wallet + node: the clock and the chain's DAA score move only when
/// the runner waits, so a test that "waits minutes" finishes at once.
class FakeEnv implements QuantumUpgradeEnv {
  FakeEnv(this.coins);
  List<Utxo> coins;
  bool locked = false;
  int scoreNow = 100000;
  DateTime clock = DateTime(2026, 12, 14);
  final sends = <List<Utxo>>[];
  final destinations = <String>[];
  // injected failures, consumed one per send attempt
  final failures = <Object?>[];
  // when a failure is "after the node took it" the coins are spent anyway
  bool failureAfterTaken = false;
  int refreshes = 0;
  bool refreshThrows = false;

  @override
  List<Utxo> allCoins() => List.of(coins);
  @override
  List<Utxo> spendableCoins() => [
        for (final u in coins)
          if (u.utxoEntry.blockDaaScore + BigInt.from(1000) < BigInt.from(scoreNow)) u
      ];
  @override
  BigInt score() => BigInt.from(scoreNow);
  @override
  double daaPerSecond() => 5;
  @override
  bool get walletLocked => locked;
  @override
  bool isOwnQuantumAddress(String a) => a == _quantumMain;
  @override
  Future<void> sendChunk(String dest, List<Utxo> chunk) async {
    final f = failures.isEmpty ? null : failures.removeAt(0);
    if (f != null && !failureAfterTaken) throw f;
    sends.add(chunk);
    destinations.add(dest);
    final keys = {for (final u in chunk) coinKey(u)};
    coins = [
      for (final u in coins)
        if (!keys.contains(coinKey(u))) u,
      coin(dest, chunk.fold(BigInt.zero, (s, u) => s + u.utxoEntry.amount),
          daa: scoreNow),
    ];
    if (f != null) throw f;
  }

  @override
  Future<void> refreshCoins() async {
    refreshes++;
    if (refreshThrows) throw Exception('unavailable');
  }

  @override
  bool coinListIsFresh() => true;
  @override
  DateTime now() => clock;
  @override
  Future<void> pause(Duration d) async {
    clock = clock.add(d);
    scoreNow += (d.inMilliseconds * daaPerSecond() / 1000).round();
  }
}

Future<List<UpgradeProgress>> runAll(QuantumUpgradeRunner r) =>
    r.run().toList();

void main() {
  group('choosing what to move', () {
    test('all: classic coins only; quantum coins and dust are left alone', () {
      final coins = [
        coin(_classicA, hoo(5)),
        coin(_classicB, hoo(7)),
        coin(_quantumMain, hoo(9)),
        coin(_classicA, BigInt.from(40000)), // more than 3 fees: worth moving
        coin(_classicA, BigInt.from(30000)), // exactly 3 fees: too small
        coin(_classicA, BigInt.from(20000)), // too small
      ];
      final t = chooseUpgradeTarget(coins, const UpgradeSelection.all());
      expect(t.count, 3);
      expect(t.tooSmall, 2);
      expect(t.keys.contains(coinKey(coins[2])), isFalse,
          reason: 'a quantum-safe coin is never an upgrade');
      expect(t.total, hoo(12) + BigInt.from(40000));
    });

    test('amount: smallest coins first until the total reaches it', () {
      final coins = [
        coin(_classicA, hoo(50)),
        coin(_classicA, hoo(3)),
        coin(_classicA, hoo(4)),
        coin(_classicA, hoo(10)),
      ];
      final t = chooseUpgradeTarget(coins, UpgradeSelection.amount(hoo(6)));
      expect(t.total, hoo(7), reason: '3 + 4 reaches 6');
      expect(t.count, 2);
      final none = chooseUpgradeTarget(coins, UpgradeSelection.amount(BigInt.zero));
      expect(none.isEmpty, isTrue);
    });

    test('account addresses are skipped', () {
      final a = coin(_classicA, hoo(5));
      final b = coin(_classicB, hoo(5));
      final t = chooseUpgradeTarget([a, b], const UpgradeSelection.all(),
          skipAddresses: {_classicB});
      expect(t.keys, {coinKey(a)});
    });

    test('chosen coins: exactly those, but never a quantum one', () {
      final a = coin(_classicA, hoo(5));
      final q = coin(_quantumMain, hoo(5));
      final b = coin(_classicB, hoo(5));
      final t = chooseUpgradeTarget(
          [a, q, b], UpgradeSelection.coins({coinKey(a), coinKey(q)}));
      expect(t.keys, {coinKey(a)});
    });
  });

  group('planning a round', () {
    test('200 coins make chunks of 84, 84, 32, largest first, target only', () {
      final coins = [for (var i = 0; i < 200; i++) coin(_classicA, hoo(1 + i))];
      final extra = coin(_classicA, hoo(500)); // not in the target
      final dest = {for (final u in coins) coinKey(u): _quantumMain};
      final chunks =
          planUpgradeRound(spendable: [...coins, extra], destinations: dest);
      expect(chunks.map((c) => c.$2.length), [84, 84, 32]);
      expect(chunks.map((c) => c.$1).toSet(), {_quantumMain});
      expect(chunks.first.$2.first.utxoEntry.amount, hoo(200));
      expect(chunks.expand((c) => c.$2).any((u) => coinKey(u) == coinKey(extra)),
          isFalse);
    });

    test('coins for different destinations never share a transaction', () {
      final a = [for (var i = 0; i < 3; i++) coin(_classicA, hoo(1 + i))];
      final b = [for (var i = 0; i < 2; i++) coin(_classicB, hoo(5 + i))];
      final dest = {
        for (final u in a) coinKey(u): _quantumMain,
        for (final u in b) coinKey(u): _quantumOther,
      };
      final chunks = planUpgradeRound(spendable: [...a, ...b], destinations: dest);
      expect(chunks.length, 2);
      for (final (d, coins) in chunks) {
        expect(coins.every((u) => dest[coinKey(u)] == d), isTrue);
      }
    });

    test('a quantum coin in the target set is still never planned', () {
      final q = coin(_quantumMain, hoo(5));
      final chunks = planUpgradeRound(
          spendable: [q], destinations: {coinKey(q): _quantumMain});
      expect(chunks, isEmpty);
    });
  });

  group('the runner', () {
    QuantumUpgradeRunner runner(FakeEnv env, Set<String> keys,
            {String to = ''}) =>
        QuantumUpgradeRunner(env,
            destinations: {for (final k in keys) k: to.isEmpty ? _quantumMain : to});

    test('moves every chosen coin to the wallet\'s own quantum address',
        () async {
      final coins = [for (var i = 0; i < 200; i++) coin(_classicA, hoo(1 + i))];
      final env = FakeEnv(coins);
      final keys = chooseUpgradeTarget(coins, const UpgradeSelection.all()).keys;
      final progress = await runAll(runner(env, keys));
      expect(progress.last.phase, UpgradePhase.done);
      expect(env.sends.length, 3);
      expect(env.destinations.toSet(), {_quantumMain});
      expect(env.allCoins().where(isClassicCoin), isEmpty);
      expect(env.allCoins().length, 3, reason: 'one quantum coin per batch');
      expect(progress.last.fraction, 1.0);
    });

    test('waits for new coins to age, then moves them', () async {
      final young = [for (var i = 0; i < 5; i++) coin(_classicA, hoo(2), daa: 99900)];
      final env = FakeEnv(young);
      final keys = chooseUpgradeTarget(young, const UpgradeSelection.all()).keys;
      final progress = await runAll(runner(env, keys));
      expect(progress.any((p) => p.phase == UpgradePhase.waiting), isTrue);
      expect(progress.last.phase, UpgradePhase.done);
      expect(env.allCoins().where(isClassicCoin), isEmpty);
    });

    test('only the chosen set moves; later rounds never grow it', () async {
      final coins = [for (var i = 0; i < 10; i++) coin(_classicA, hoo(5))];
      final env = FakeEnv(coins);
      final t = chooseUpgradeTarget(coins, UpgradeSelection.amount(hoo(12)));
      expect(t.count, 3);
      final progress = await runAll(runner(env, t.keys));
      expect(progress.last.phase, UpgradePhase.done);
      expect(env.allCoins().where(isClassicCoin).length, 7);
    });

    test('a timeout after the node took the send does not send twice',
        () async {
      final coins = [for (var i = 0; i < 10; i++) coin(_classicA, hoo(3))];
      final env = FakeEnv(coins)
        ..failureAfterTaken = true
        ..failures.add(TimeoutException('slow'));
      final keys = chooseUpgradeTarget(coins, const UpgradeSelection.all()).keys;
      final progress = await runAll(runner(env, keys));
      expect(progress.last.phase, UpgradePhase.done);
      expect(env.sends.length, 1, reason: 'the coins were already spent once');
      expect(env.allCoins().where(isClassicCoin), isEmpty);
    });

    test('a dropped connection is retried, then it carries on', () async {
      final coins = [for (var i = 0; i < 4; i++) coin(_classicA, hoo(3))];
      final env = FakeEnv(coins)..failures.add(Exception('UNAVAILABLE'));
      final keys = chooseUpgradeTarget(coins, const UpgradeSelection.all()).keys;
      final progress = await runAll(runner(env, keys));
      expect(progress.last.phase, UpgradePhase.done);
      expect(env.sends.length, 1);
    });

    test('a locked wallet pauses the job and leaves the coins untouched',
        () async {
      final coins = [for (var i = 0; i < 4; i++) coin(_classicA, hoo(3))];
      final env = FakeEnv(coins)..locked = true;
      final keys = chooseUpgradeTarget(coins, const UpgradeSelection.all()).keys;
      final progress = await runAll(runner(env, keys));
      expect(progress.last.phase, UpgradePhase.paused);
      expect(env.sends, isEmpty);
    });

    test('a destination that is not the wallet\'s own quantum address: nothing is sent',
        () async {
      final coins = [for (var i = 0; i < 4; i++) coin(_classicA, hoo(3))];
      final env = FakeEnv(coins);
      final keys = chooseUpgradeTarget(coins, const UpgradeSelection.all()).keys;
      final progress = await runAll(runner(env, keys, to: _quantumOther));
      expect(progress.last.phase, UpgradePhase.failed);
      expect(env.sends, isEmpty);
      final classicDest = FakeEnv(coins);
      final p2 = await runAll(runner(classicDest, keys, to: _classicA));
      expect(p2.last.phase, UpgradePhase.failed);
      expect(classicDest.sends, isEmpty);
    });

    test('nothing to upgrade says so and sends nothing', () async {
      final env = FakeEnv([coin(_quantumMain, hoo(5))]);
      final progress = await runAll(runner(env, const {}));
      expect(progress.last.phase, UpgradePhase.done);
      expect(env.sends, isEmpty);
    });

    test('stop ends the job at once, coins safe', () async {
      final coins = [for (var i = 0; i < 300; i++) coin(_classicA, hoo(3))];
      final env = FakeEnv(coins);
      final keys = chooseUpgradeTarget(coins, const UpgradeSelection.all()).keys;
      final r = runner(env, keys);
      final seen = <UpgradeProgress>[];
      await for (final p in r.run()) {
        seen.add(p);
        if (p.phase == UpgradePhase.moving && p.sent == 1) r.stop();
      }
      expect(seen.last.phase, UpgradePhase.stopped);
      expect(env.allCoins().where(isClassicCoin).isNotEmpty, isTrue);
    });

    test('the node not answering ends it with a calm message', () async {
      final coins = [for (var i = 0; i < 4; i++) coin(_classicA, hoo(3))];
      final env = FakeEnv(coins)..refreshThrows = true;
      final keys = chooseUpgradeTarget(coins, const UpgradeSelection.all()).keys;
      final progress = await runAll(runner(env, keys));
      expect(progress.last.phase, UpgradePhase.failed);
      expect(progress.last.message.contains('safe'), isTrue);
    });
  });
}
