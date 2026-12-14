import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoosat_mobile/hoosat/hoosat.dart';
import 'package:hoosat_mobile/hoosat/transaction/input_limits.dart';
import 'package:hoosat_mobile/hoosat/transaction/mass_calculator.dart';
import 'package:hoosat_mobile/hoosat/transaction/txscript.dart';

final _classic = Address.publicKey(
    prefix: AddressPrefix.hoosat, publicKey: Uint8List(32)..[0] = 1);
final _quantum = Address.pubKeyHashMLDSA44(
    prefix: AddressPrefix.hoosat, hash: Uint8List(32)..[0] = 2);

int _n = 0;
Utxo coin(Address a, BigInt amount) => Utxo(
      address: a.encoded,
      outpoint: Outpoint(
          transactionId: (++_n).toRadixString(16).padLeft(64, '0'), index: 0),
      utxoEntry: UtxoEntry(
        amount: amount,
        scriptPublicKey: payToAddressScript(a),
        blockDaaScore: BigInt.zero,
        isCoinbase: false,
      ),
    );

void main() {
  test('maxInputsFor never allows a transaction over the 100,000 mass limit '
      '(random mixes of quantum-safe and standard coins)', () {
    final rnd = Random(20261214);
    for (var round = 0; round < 300; round++) {
      final coins = [
        for (var i = 0; i < 1 + rnd.nextInt(120); i++)
          coin(rnd.nextInt(100) < rnd.nextInt(100) ? _quantum : _classic,
              BigInt.from(100000000 * (1 + rnd.nextInt(50)))),
      ];
      final n = maxInputsFor(coins);
      expect(n, lessThanOrEqualTo(kMaxInputsPerTransaction));
      if (n == 0) continue;
      final chosen = coins.take(n).toList();
      final total = chosen.fold(BigInt.zero, (s, u) => s + u.utxoEntry.amount);
      final fee = kFeePerInput * BigInt.from(n);
      // pay almost everything, change back to a quantum-safe address
      final tx = TransactionBuilder(utxos: chosen).createUnsignedTransaction(
        toAddress: _classic,
        amountRaw: total ~/ BigInt.two,
        changeAddress: _quantum,
        preselectedUtxos: chosen,
      );
      final mass = MassCalculator.defaultCalculator.calcTxOverallMass(tx: tx);
      expect(mass < kMaximumStandardTransactionMass, isTrue,
          reason: 'round $round: $n inputs -> mass $mass');
      expect(total > fee, isTrue);
    }
  });

  test('one more input than maxInputsFor would go over the budget', () {
    // 19 quantum: fits; the 20th: fits; the 21st never
    final q = [for (var i = 0; i < 25; i++) coin(_quantum, BigInt.from(500000000))];
    expect(maxInputsFor(q), 20);
    final tx21 = () => TransactionBuilder(utxos: q.take(21).toList())
        .createUnsignedTransaction(
            toAddress: _classic,
            amountRaw: BigInt.from(500000000),
            changeAddress: _quantum,
            preselectedUtxos: q.take(21).toList());
    expect(tx21, throwsA(isA<TooManyQuantumInputsException>()));
  });
}
