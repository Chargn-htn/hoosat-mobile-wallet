import 'package:flutter_test/flutter_test.dart';
import 'package:hoosat_mobile/quantum_upgrade/quantum_upgrade_dialog.dart';

void main() {
  test('the optional amount: empty or nonsense means "all"', () {
    expect(parseUpgradeAmount(''), isNull);
    expect(parseUpgradeAmount('   '), isNull);
    expect(parseUpgradeAmount('abc'), isNull);
    expect(parseUpgradeAmount('0'), isNull);
    expect(parseUpgradeAmount('-5'), isNull);
  });

  test('the optional amount: HTN to sompi, dot or comma', () {
    expect(parseUpgradeAmount('1'), BigInt.from(100000000));
    expect(parseUpgradeAmount('1.5'), BigInt.from(150000000));
    expect(parseUpgradeAmount('1,5'), BigInt.from(150000000));
    expect(parseUpgradeAmount(' 0.00000001 '), BigInt.one);
    expect(parseUpgradeAmount('1234.56789012'), BigInt.from(123456789012));
  });
}
