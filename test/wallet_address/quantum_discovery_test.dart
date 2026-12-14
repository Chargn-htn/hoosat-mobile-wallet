import 'dart:io';

import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoosat_mobile/hoosat/grpc/rpc.pb.dart';
import 'package:hoosat_mobile/hoosat/hoosat.dart';
import 'package:hoosat_mobile/wallet_address/quantum_discovery.dart';

// A pretend node answering balances; everything else is unused here.
class _Node extends VoidHoosatClient {
  _Node(this.balances, {this.failTimes = 0});
  final Map<String, int> balances;
  int failTimes;
  int calls = 0;
  @override
  Future<List<RpcBalancesByAddressesEntry>> getBalancesByAddresses(
      Iterable<String> addresses) async {
    calls++;
    if (failTimes > 0) {
      failTimes--;
      throw const SocketException('Channel shutting down');
    }
    return [
      for (final a in addresses)
        RpcBalancesByAddressesEntry(
            address: a, balance: Int64(balances[a] ?? 0)),
    ];
  }
}

void main() {
  test('used = has funds now (the node\'s balances); empty ones need the explorer',
      () async {
    final node = _Node({'a': 5, 'b': 0, 'c': 1});
    final used = await quantumUsedAmong(node, null, ['a', 'b', 'c']);
    expect(used, {'a', 'c'});
  });

  test('a node error is passed on (the caller retries)', () async {
    final node = _Node({}, failTimes: 1);
    await expectLater(quantumUsedAmong(node, null, ['a']), throwsA(isA<SocketException>()));
  });
}
