import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoosat_mobile/hoosat/hoosat.dart';
import 'package:hoosat_mobile/quantum_upgrade/quantum_status.dart';

final _classic = Address.publicKey(
        prefix: AddressPrefix.hoosat, publicKey: Uint8List(32)..[0] = 1)
    .encoded;
final _quantum = Address.pubKeyHashMLDSA44(
        prefix: AddressPrefix.hoosat, hash: Uint8List(32)..[0] = 2)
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

QuantumStatus status({
  Set<String> skip = const {},
  bool can = true,
  String? reason,
  bool pool = true,
  List<Utxo> coins = const [],
}) =>
    computeQuantumStatus(
        canUseQuantum: can,
        blockedReason: reason,
        hasPool: pool,
        coins: coins,
        skipAddresses: skip);

void main() {
  test('a wallet that can never be quantum-safe says why and offers nothing', () {
    final s = status(can: false, reason: 'passphrase', coins: [coin(_classic, 100000000)]);
    expect(s.kind, QuantumStatusKind.unavailable);
    expect(s.blockedReason, 'passphrase');
    expect(s.offersUpgrade, isFalse);
  });

  test('no pool yet: the upgrade is offered', () {
    final s = status(pool: false, coins: [coin(_classic, 100000000)]);
    expect(s.kind, QuantumStatusKind.notEnabled);
    expect(s.offersUpgrade, isTrue);
  });

  test('a pool and standard coins worth moving: offered, with the numbers', () {
    final s = status(coins: [
      coin(_classic, 500000000),
      coin(_classic, 250000000),
      coin(_quantum, 900000000),
    ]);
    expect(s.kind, QuantumStatusKind.hasStandardCoins);
    expect(s.standardCoins, 2);
    expect(s.standardTotal, BigInt.from(750000000));
    expect(s.quantumCoins, 1);
    expect(s.quantumTotal, BigInt.from(900000000));
    expect(s.offersUpgrade, isTrue);
  });

  test('only dust left on a standard address: all safe, nothing offered', () {
    final s = status(coins: [coin(_classic, 20000), coin(_quantum, 100000000)]);
    expect(s.kind, QuantumStatusKind.allSafe);
    expect(s.offersUpgrade, isFalse);
  });

  test('an empty wallet with a pool is all safe', () {
    expect(status().kind, QuantumStatusKind.allSafe);
  });

  test('coins set aside in an account do not count and are never chosen', () {
    final acct = coin(_classic, 500000000);
    final s2 = status(coins: [acct, coin(_quantum, 100000000)], skip: {acct.address});
    expect(s2.kind, QuantumStatusKind.allSafe);
    expect(s2.standardCoins, 0);
  });
}
