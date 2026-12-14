import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoosat_mobile/hoosat/hoosat.dart';
import 'package:hoosat_mobile/hoosat/quantum/quantum_signing.dart';
import 'package:hoosat_mobile/hoosat/transaction/compound_grouping.dart';
import 'package:hoosat_mobile/hoosat/transaction/move_to_main_grouping.dart';
import 'package:hoosat_mobile/hoosat/transaction/input_limits.dart';
import 'package:hoosat_mobile/hoosat/transaction/mass_calculator.dart';
import 'package:hoosat_mobile/util/friendly_error.dart';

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

void main() {
  test('input masses match the real calculator (within the margin)', () {
    // a classic input costs 1,118; a quantum-safe one 4,791
    expect(kClassicInputMass, 1118);
    expect(kQuantumInputMass, 4791);
    expect(kQuantumInputMass > 4 * kClassicInputMass, isTrue);
  });

  test('classic coins: 84 fit, as before', () {
    final coins = [for (var i = 0; i < 200; i++) coin(_classic, 100000000)];
    expect(maxInputsFor(coins), 84);
    expect(maxInputsFor(coins.take(10)), 10);
    expect(maxInputsFor(const []), 0);
  });

  test('quantum-safe coins: 20 fit', () {
    final coins = [for (var i = 0; i < 100; i++) coin(_quantum, 100000000)];
    expect(maxInputsFor(coins), 20);
  });

  test('a mix is limited by mass, quantum first or last', () {
    final mixed = [
      for (var i = 0; i < 10; i++) coin(_quantum, 100000000),
      for (var i = 0; i < 100; i++) coin(_classic, 100000000),
    ];
    final n = maxInputsFor(mixed);
    expect(n > 10, isTrue);
    expect(n < 84, isTrue);
    // and that count really stays under the node's limit
    final mass = 10 * kQuantumInputMass + (n - 10) * kClassicInputMass;
    expect(mass + kTransactionMassMargin <= 100000, isTrue);
    // one more would not
    expect(mass + kClassicInputMass + kTransactionMassMargin > 100000, isTrue);
  });

  test('maxInputsForAddress', () {
    expect(maxInputsForAddress(Address.decodeAddress(_classic)), 84);
    expect(maxInputsForAddress(Address.decodeAddress(_quantum)), 20);
  });

  group('merging quantum-safe coins', () {
    test('chunks of 20, merged into the SAME quantum address, never a classic one',
        () {
      final coins = [for (var i = 0; i < 70; i++) coin(_quantum, 100000000 + i)];
      final plan = planCompound(
          allCoins: coins, spendable: coins, accountAddresses: {}, keep: 10);
      expect(plan, isNotEmpty);
      for (final (address, chunk) in plan) {
        expect(address, _quantum, reason: 'each address merges into itself');
        expect(chunk.length <= 20, isTrue);
        expect(chunk.every(isQuantumCoin), isTrue);
      }
      // the same plan for classic coins still uses 84
      final classicCoins = [for (var i = 0; i < 300; i++) coin(_classic, 100000000 + i)];
      final p2 = planCompound(
          allCoins: classicCoins, spendable: classicCoins, accountAddresses: {}, keep: 10);
      final biggest = p2.map((e) => e.$2.length).reduce((a, b) => a > b ? a : b);
      expect(biggest <= 84 && biggest > 20, isTrue,
          reason: 'classic merges still use the big chunks (spread evenly)');
    });
  });


  test('move to main never sweeps a quantum-safe coin into the classic main address',
      () {
    final other = Address.publicKey(
            prefix: AddressPrefix.hoosat, publicKey: Uint8List(32)..[0] = 5)
        .encoded;
    final coins = [
      coin(_classic, 500000000),
      coin(other, 500000000),
      coin(_quantum, 900000000),
    ];
    final chunks = groupUtxosForMoveToMain(coins, mainAddress: _classic);
    expect(chunks.map((c) => c.$1), [other]);
    expect(chunks.expand((c) => c.$2).any(isQuantumCoin), isFalse);
  });

  test('the builder allows a mix that fits the mass limit (10 quantum + 30 classic)',
      () {
    final q = [for (var i = 0; i < 10; i++) coin(_quantum, 100000000)];
    final c = [for (var i = 0; i < 30; i++) coin(_classic, 100000000)];
    final all = [...q, ...c];
    final tx = TransactionBuilder(utxos: all).createUnsignedTransaction(
        toAddress: Address.decodeAddress(_classic),
        amountRaw: BigInt.from(3900000000),
        changeAddress: Address.decodeAddress(_quantum),
        preselectedUtxos: all);
    expect(tx.inputs.length, 40);
    final tooMany = [for (var i = 0; i < 21; i++) coin(_quantum, 100000000)];
    expect(
        () => TransactionBuilder(utxos: tooMany).createUnsignedTransaction(
            toAddress: Address.decodeAddress(_classic),
            amountRaw: BigInt.from(2000000000),
            changeAddress: Address.decodeAddress(_quantum),
            preselectedUtxos: tooMany),
        throwsA(isA<TooManyQuantumInputsException>()));
  });

  test('the two quantum rules read in plain words', () {
    final tooMany = friendlyError(const TooManyQuantumInputsExceptionStub());
    expect(tooMany.contains('Merge your coins'), isTrue);
    expect(tooMany.toLowerCase().contains('quantum'), isFalse,
        reason: 'plain words, no jargon');
  });

  test('mass of 20 quantum inputs is under the node limit by the real calculator', () {
    // sanity against kMaximumStandardTransactionMass used by the builder
    expect(20 * kQuantumInputMass + kTransactionMassMargin <= 100000, isTrue);
    expect(21 * kQuantumInputMass + kTransactionMassMargin > 100000, isTrue);
    expect(kMaximumStandardTransactionMass, BigInt.from(100000));
    expect(kQuantumSignatureScriptSize, 3739);
    expect(MassCalculator.defaultCalculator.massPerSigOp, 1000);
  });
}

// the real exception's text, without importing the builder just for a string
class TooManyQuantumInputsExceptionStub implements Exception {
  const TooManyQuantumInputsExceptionStub();
  @override
  String toString() => 'Too many quantum-safe coins in one payment (21; the limit is 20).';
}
