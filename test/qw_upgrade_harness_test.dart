// QWDEV upgrade-engine harness (LOCAL, never committed). Runs the REAL
// QuantumUpgradeRunner against the Node4 testnet with throwaway wallet QW_NAME.
//   QW_STEP=upgrade QW_NAME=QWDEV-B [QW_CHUNK=3] [QW_AMOUNT=<tHTN>]
//   QW_STEP=state   QW_NAME=QWDEV-B   -> where the coins are now
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoosat_mobile/hoosat/bip39/bip39.dart' as bip39;
import 'package:hoosat_mobile/hoosat/client/hoosat_client.dart';
import 'package:hoosat_mobile/hoosat/hoosat.dart';
import 'package:hoosat_mobile/hoosat/quantum/quantum_keys.dart';
import 'package:hoosat_mobile/quantum_upgrade/upgrade_plan.dart';
import 'package:hoosat_mobile/quantum_upgrade/upgrade_runner.dart';

const _node = '192.168.40.248:42422';
final _dir = '${Platform.environment['HOME']}/phone-quantum/testnet-wallets';

class _W implements SignerBase, QuantumSignerBase {
  final Uint8List seed;
  final HdWallet classic;
  final classicKeys = <String, KeyPair>{};
  final quantumKeys = <String, QuantumKeyPair>{};
  final List<Address> classicAddrs = [], quantumRecv = [], quantumChange = [];
  _W(this.seed) : classic = HdWallet.forSeed(seed, type: HdWalletType.schnorr) {
    for (var i = 0; i < 5; i++) {
      for (final chain in [0, 1]) {
        final kp = classic.deriveKeyPair(typeIndex: chain, index: i);
        final a = Address.publicKey(prefix: AddressPrefix.hoosatTest, publicKey: kp.publicKey);
        classicKeys[a.encoded] = kp;
        classicAddrs.add(a);
        final q = deriveQuantumKeyPair(seed, chain, i);
        final qa = Address.pubKeyHashMLDSA44(prefix: AddressPrefix.hoosatTest, hash: q.publicKeyHash);
        quantumKeys[qa.encoded] = q;
        (chain == 0 ? quantumRecv : quantumChange).add(qa);
      }
    }
  }
  List<String> get allAddresses => [
        ...classicAddrs.map((a) => a.encoded),
        ...quantumRecv.map((a) => a.encoded),
        ...quantumChange.map((a) => a.encoded),
      ];
  @override
  Future<bool> canSignForAddress(Address a) async =>
      classicKeys.containsKey(a.encoded) || quantumKeys.containsKey(a.encoded);
  @override
  Future<Uint8List> sign(Uint8List d, Address a) async =>
      signSchnorr(hash: d, privateKey: classicKeys[a.encoded]!.privateKey);
  @override
  Future<List<Uint8List>> signMany(List<Uint8List> d, Address a) async => [
        for (final x in d)
          signSchnorr(hash: x, privateKey: classicKeys[a.encoded]!.privateKey)
      ];
  @override
  Future<({List<Uint8List> signatures, Uint8List publicKey})> signManyQuantum(
      List<Uint8List> m, Address a) async {
    final kp = quantumKeys[a.encoded]!;
    return (signatures: [for (final x in m) signMlDsa44(kp.secretKey, x)], publicKey: kp.publicKey);
  }
}

class _Env implements QuantumUpgradeEnv {
  final _W w;
  final HoosatClient client;
  late final WalletService service = WalletService(signer: w, client: client);
  List<Utxo> fetched = [];
  final held = <String>{};
  BigInt scoreNow = BigInt.zero;
  _Env(this.w, this.client);

  @override
  List<Utxo> allCoins() => [for (final u in fetched) if (!held.contains(coinKey(u))) u];
  @override
  List<Utxo> spendableCoins() => [
        for (final u in allCoins())
          if (u.utxoEntry.blockDaaScore + BigInt.from(1000) < scoreNow) u
      ];
  @override
  BigInt score() => scoreNow;
  @override
  double daaPerSecond() => 1.0;
  @override
  bool get walletLocked => false;
  @override
  String quantumDestination() => w.quantumRecv.first.encoded;
  @override
  bool isOwnQuantumAddress(String a) => w.quantumKeys.containsKey(a);
  @override
  Future<void> sendChunk(String dest, List<Utxo> chunk) async {
    if (!isOwnQuantumAddress(dest)) throw StateError('not our quantum address');
    final tx = service.createCompoundTx(
        compoundAddress: Address.decodeAddress(dest),
        spendableUtxos: chunk,
        feePerInput: kFeePerInput);
    final id = await service.sendTransaction(tx.tx);
    print('  sent ${chunk.length} coins -> $id');
    held.addAll(chunk.map(coinKey));
  }

  @override
  Future<void> refreshCoins() async {
    final e = await client.getUtxosByAddresses(w.allAddresses);
    fetched = e.map(Utxo.fromRpc).toList();
    final info = await client.getBlockDagInfo();
    scoreNow = BigInt.from(info.virtualDaaScore.toInt());
    held.removeWhere((k) => !fetched.any((u) => coinKey(u) == k));
  }

  @override
  bool coinListIsFresh() => !fetched.any((u) => held.contains(coinKey(u)));
  @override
  DateTime now() => DateTime.now();
  @override
  Future<void> pause(Duration d) => Future<void>.delayed(d);
}

void main() {
  final step = Platform.environment['QW_STEP'];
  final name = Platform.environment['QW_NAME'] ?? 'QWDEV-B';
  test('QWDEV upgrade step: $step', () async {
    final seed = bip39.mnemonicToSeed(File('$_dir/$name.mnemonic').readAsStringSync().trim());
    final w = _W(seed);
    final client = HoosatClient.url(_node);
    try {
      final env = _Env(w, client);
      await env.refreshCoins();
      void show(String when) {
        final classicN = env.allCoins().where(isClassicCoin);
        final quantumN = env.allCoins().where((u) => !isClassicCoin(u));
        BigInt sum(Iterable<Utxo> l) => l.fold(BigInt.zero, (s, u) => s + u.utxoEntry.amount);
        print('$when: classic ${classicN.length} coins ${sum(classicN) / BigInt.from(100000000)} tHTN | quantum ${quantumN.length} coins ${sum(quantumN) / BigInt.from(100000000)} tHTN (DAA ${env.scoreNow})');
      }
      show('STATE');
      if (step != 'upgrade') return;
      final amount = Platform.environment['QW_AMOUNT'];
      final sel = amount == null
          ? const UpgradeSelection.all()
          : UpgradeSelection.amount(BigInt.from((double.parse(amount) * 1e8).round()));
      final target = chooseUpgradeTarget(env.allCoins(), sel);
      print('TARGET ${target.count} coins, ${target.total / BigInt.from(100000000)} tHTN, too small: ${target.tooSmall}');
      final runner = QuantumUpgradeRunner(env,
          targetKeys: target.keys,
          chunkSize: int.parse(Platform.environment['QW_CHUNK'] ?? '84'),
          settleWait: const Duration(seconds: 5));
      UpgradeProgress? last;
      await for (final p in runner.run()) {
        last = p;
        print('  [${p.phase.name}] ${p.message} (${p.coinsLeft}/${p.coinsAtStart} left)');
      }
      print('FINAL ${last?.phase.name}: ${last?.message}');
      await env.refreshCoins();
      show('AFTER');
    } finally {
      await client.close();
    }
  }, skip: step == null ? 'set QW_STEP' : false, timeout: const Timeout(Duration(minutes: 40)));
}
