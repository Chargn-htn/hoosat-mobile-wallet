import '../quantum/quantum_signing.dart';
import '../types/address.dart';
import 'types.dart';

/// Mass an input adds to a transaction: its bytes plus 1,000 for the signature
/// check. A classic input is about 1.1 KB-mass, a quantum-safe (ML-DSA-44) one
/// about 4.8 (its 3,739-byte signature script).
const kClassicInputMass = 36 + 8 + 66 + 8 + 1000;
const kQuantumInputMass = 36 + 8 + kQuantumSignatureScriptSize + 8 + 1000;

/// Room kept for the outputs and the transaction's own fields.
const kTransactionMassMargin = 4000;

bool isQuantumCoin(Utxo u) {
  try {
    return isQuantumAddress(Address.decodeAddress(u.address));
  } catch (_) {
    return false;
  }
}

/// How many of [coins], taken in the order given, fit in ONE standard
/// transaction: never more than [kMaxInputsPerTransaction], and no more than the
/// mass limit allows (about 20 quantum-safe inputs, or 84 classic ones).
int maxInputsFor(Iterable<Utxo> coins) {
  var mass = 0;
  var quantum = 0;
  var n = 0;
  final budget = kMaximumStandardTransactionMass.toInt() - kTransactionMassMargin;
  for (final u in coins) {
    if (n >= kMaxInputsPerTransaction) break;
    final q = isQuantumCoin(u);
    if (q && quantum >= kMaxQuantumInputsPerTransaction) break;
    final m = q ? kQuantumInputMass : kClassicInputMass;
    if (mass + m > budget) break;
    mass += m;
    if (q) quantum++;
    n++;
  }
  return n;
}

/// The most inputs a transaction can take from [address] alone.
int maxInputsForAddress(Address address) =>
    isQuantumAddress(address) ? kMaxQuantumInputsPerTransaction : kMaxInputsPerTransaction;
