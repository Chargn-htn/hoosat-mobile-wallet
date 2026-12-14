import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:hoosat_mobile/database/boxes/generic_box.dart';
import 'package:hoosat_mobile/settings/settings_repository.dart';
import 'package:hoosat_mobile/wallet_address/quantum_auto_setup.dart';

void main() {
  late Directory dir;
  late SettingsRepository repo;
  setUp(() async {
    dir = await Directory.systemTemp.createTemp('qoptout');
    Hive.init(dir.path);
    repo = SettingsRepository(GenericBox(await Hive.openBox('qoptout')));
  });
  tearDown(() async {
    await Hive.deleteFromDisk();
    await dir.delete(recursive: true);
  });

  test('a wallet is not opted out until it says so, per wallet', () async {
    expect(quantumOptedOut(repo, 'w1'), isFalse);
    await setQuantumOptOut(repo, 'w1', true);
    expect(quantumOptedOut(repo, 'w1'), isTrue);
    expect(quantumOptedOut(repo, 'w2'), isFalse);
  });

  test('pressing Upgrade later clears it', () async {
    await setQuantumOptOut(repo, 'w1', true);
    await setQuantumOptOut(repo, 'w1', false);
    expect(quantumOptedOut(repo, 'w1'), isFalse);
  });
}
