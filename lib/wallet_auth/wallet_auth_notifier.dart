import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../hoosat/hoosat.dart';
import '../hoosat/quantum/quantum_keys.dart';
import '../util/encryption_util.dart';
import '../wallet/wallet_vault.dart';
import 'wallet_auth_types.dart';

Uint8List _computeSignDataSchnorr(List<Uint8List> params) {
  return signSchnorr(hash: params.first, privateKey: params.last);
}

/// params: [privateKey, hash1, hash2, ...] -> one signature per hash, signed in
/// a single background isolate (one start-up instead of one per signature).
List<Uint8List> _computeSignManySchnorr(List<Uint8List> params) {
  final privateKey = params.first;
  return [
    for (final hash in params.skip(1))
      signSchnorr(hash: hash, privateKey: privateKey),
  ];
}

/// params: (bip39SeedHex, chain, index, messages) -> one ML-DSA-44 signature
/// per message plus the public key, in a single background isolate.
({List<Uint8List> signatures, Uint8List publicKey}) _computeSignManyQuantum(
    (String, int, int, List<Uint8List>) a) {
  final kp = deriveQuantumKeyPair(hexToBytes(a.$1), a.$2, a.$3);
  return (
    signatures: [for (final m in a.$4) signMlDsa44(kp.secretKey, m)],
    publicKey: kp.publicKey,
  );
}

class WalletAuthNotifier extends StateNotifier<WalletAuth> {
  final WalletVault walletVault;

  WalletAuthNotifier(this.walletVault, WalletAuth auth) : super(auth);

  static Future<Uint8List> computeSignDataSchnorr(
    Uint8List data,
    Uint8List privateKey,
  ) {
    return compute(_computeSignDataSchnorr, [data, privateKey]);
  }

  Future<void> checkEncryptedState() async {
    final isEncrypted = await walletVault.seedIsEncrypted();
    state = state.copyWith(isEncrypted: isEncrypted);
  }

  bool get walletIsLocked => state.isLocked;
  bool get walletIsEncrypted => state.isEncrypted;

  bool get walletIsLegacy => state.wallet.isLegacy;

  bool get needsPasswordAuth =>
      state.isEncrypted && state.encryptedSecret == null;

  Future<String> _getSeed() async {
    if (state.isLocked) {
      throw Exception('Wallet is locked');
    }

    if (!state.isEncrypted) {
      final seed = await walletVault.getSeed();

      if (EncryptionUtil.isEncryptedHex(seed)) {
        throw Exception('Seed is password protected');
      }
      return seed;
    }

    final secret = state.encryptedSecret;
    if (secret == null) {
      throw Exception('Wallet is encrypted');
    }

    final sessionKey = await walletVault.getSessionKey();
    return EncryptionUtil.decryptHex(secret, sessionKey);
  }

  /// Signs many hashes with ONE key: the seed is read once, the key derived
  /// once, and all signatures made in one background isolate.
  Future<List<Uint8List>> signMany(
    List<Uint8List> data, {
    required int typeIndex,
    required int index,
  }) async {
    if (data.isEmpty) return <Uint8List>[];
    final walletKind = state.wallet.kind;
    final seed = await _getSeed();
    final wallet = HdWallet.forSeedHex(seed, type: walletKind.type);
    final keyPair = wallet.deriveKeyPair(typeIndex: typeIndex, index: index);
    return compute(_computeSignManySchnorr, [keyPair.privateKey, ...data]);
  }

  Future<Uint8List> sign(
    Uint8List data, {
    required int typeIndex,
    required int index,
  }) async {
    final walletKind = state.wallet.kind;

    final seed = await _getSeed();
    final wallet = HdWallet.forSeedHex(seed, type: walletKind.type);
    final keyPair = wallet.deriveKeyPair(typeIndex: typeIndex, index: index);
    final signature = await computeSignDataSchnorr(data, keyPair.privateKey);
    return signature;
  }

  Future<Uint8List> publicKeyForPath({
    required int typeIndex,
    required int index,
  }) async {
    final seed = await _getSeed();
    final wallet = HdWallet.forSeedHex(seed, type: state.wallet.kind.type);
    final keyPair = wallet.deriveKeyPair(typeIndex: typeIndex, index: index);
    return keyPair.publicKey;
  }

  /// Can this wallet hold quantum-safe (ML-DSA-44) coins? Only a seed-based
  /// wallet whose seed is the plain (empty-passphrase) BIP39 seed can: the chain
  /// and the other wallets (Node Manager, htnwallet) derive quantum-safe keys
  /// from that seed only, so a passphrase wallet would get different keys than
  /// they would and could not be restored there. View-only and legacy (KDX)
  /// wallets have no such seed.
  bool get canUseQuantum {
    final w = state.wallet;
    return !w.isViewOnly && !w.isLegacy && !w.usesBip39Passphrase;
  }

  /// Why [canUseQuantum] is false, in words for the screen (null when it is true).
  String? get quantumBlockedReason {
    final w = state.wallet;
    if (w.usesBip39Passphrase) {
      return 'passphrase';
    }
    if (w.isLegacy) return 'legacy';
    if (w.isViewOnly) return 'viewOnly';
    return null;
  }

  /// Public-key hashes of the quantum-safe keys m/<chain>/<start ..< start+count>.
  /// Needs the wallet unlocked (the keys come from the seed, not the kpub); only
  /// the hashes (public data) leave the background workers.
  Future<List<Uint8List>> quantumPublicKeyHashes({
    required int chain,
    required int startIndex,
    required int count,
  }) async {
    if (!canUseQuantum) {
      throw StateError('This wallet cannot hold quantum-safe coins');
    }
    final seed = await _getSeed();
    return deriveQuantumPublicKeyHashes(
      bip39SeedHex: seed,
      chain: chain,
      startIndex: startIndex,
      count: count,
    );
  }

  /// Signs each 32-byte quantum message with the key m/<chain>/<index>.
  Future<({List<Uint8List> signatures, Uint8List publicKey})> signManyQuantum(
    List<Uint8List> messages, {
    required int chain,
    required int index,
  }) async {
    if (!canUseQuantum) {
      throw StateError('This wallet cannot hold quantum-safe coins');
    }
    if (messages.isEmpty) {
      throw ArgumentError('Nothing to sign');
    }
    final seed = await _getSeed();
    return compute(_computeSignManyQuantum, (seed, chain, index, messages));
  }

  Future<bool> hasMnemonic() => walletVault.hasMnemonic();

  Future<List<String>> getMnemonic({String? password}) async {
    final mnemonic = await walletVault.getMnemonic(password: password);
    return mnemonic.split(' ');
  }

  void lock() {
    state = state.copyWith(
      isLocked: true,
      encryptedSecret: null,
    );
  }

  Future<bool> unlock({String? password}) async {
    if (state.isEncrypted && password != null) {
      try {
        await _unlockWithPassword(password);
        return true;
      } catch (_) {
        return false;
      }
    }
    state = state.copyWith(isLocked: false);
    return true;
  }

  Future<void> _unlockWithPassword(String password) async {
    final seed = await walletVault.getSeed(password: password);

    final sessionKey = await walletVault.updateSessionKey();
    final encryptedSecret = EncryptionUtil.encryptHex(seed, sessionKey);

    state = state.copyWith(
      encryptedSecret: encryptedSecret,
      isLocked: false,
      isEncrypted: true,
    );
  }

  Future<void> setPassword(String password) async {
    try {
      final seed = await walletVault.getSeed();
      if (EncryptionUtil.isEncryptedHex(seed)) {
        throw Exception('Wallet is password protected');
      }
      final mnemonic = await walletVault.getMnemonic();
      final sessionKey = await walletVault.updateSessionKey();
      final encryptedSecret = EncryptionUtil.encryptHex(seed, sessionKey);

      await walletVault.setSeed(
        seed,
        mnemonic: mnemonic,
        password: password,
      );

      state = state.copyWith(
        encryptedSecret: encryptedSecret,
        isEncrypted: true,
      );
    } catch (e) {
      throw Exception('Failed to set password');
    }
  }

  Future<void> removePassword(String password) async {
    try {
      final seed = await walletVault.getSeed(password: password);
      final mnemonic = await walletVault.getMnemonic(password: password);

      await walletVault.setSeed(seed, mnemonic: mnemonic);

      state = state.copyWith(
        encryptedSecret: null,
        isEncrypted: false,
      );
    } catch (e) {
      throw Exception('Failed to remove password');
    }
  }

  Future<Uint8List> _pubKeyLegacy({
    required int typeIndex,
    required int index,
  }) async {
    final seed = await _getSeed();
    final wallet = HdWallet.forSeedHex(seed, type: HdWalletType.legacy);
    final keyPair = wallet.deriveKeyPair(
      typeIndex: typeIndex,
      index: index,
    );
    return keyPair.publicKey;
  }

  HdAddressGenerator addressGenerator(HoosatNetwork network) {
    final wallet = state.wallet;
    final prefix = addressPrefixForNetwork(network);
    final hdPubKey = wallet.hdPublicKey(network);

    return state.wallet.kind.when(
      localHdSchnorr: (_) => SchnorrAddressGenerator(
        hdPublicKey: hdPubKey,
        addressPrefix: prefix,
      ),
      localHdEcdsa: (_) => EcdsaAddressGenerator(
        hdPublicKey: hdPubKey,
        addressPrefix: prefix,
      ),
      localHdLegacy: (mainPubKey) => LegacyAddressGenerator(
        pubKeyCallback: _pubKeyLegacy,
        mainAddress: Address.publicKey(
          prefix: prefix,
          publicKey: hexToBytes(mainPubKey),
        ),
      ),
    );
  }
}
