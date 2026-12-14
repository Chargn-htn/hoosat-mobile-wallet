import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_providers.dart';
import '../app_router.dart';
import '../hoosat/hoosat.dart';
import '../l10n/l10n.dart';
import '../settings/wallet_accounts.dart';
import '../settings_advanced/compound_runner.dart' show CompoundPacer;
import '../transactions/live_feeds.dart';
import '../util/friendly_error.dart';
import '../util/keep_awake.dart';
import '../util/numberutil.dart';
import '../util/ui_util.dart';
import '../wallet_address/quantum_auto_setup.dart';
import '../wallet_address/quantum_discovery.dart';
import '../wallet_address/quantum_pool.dart';
import '../widgets/app_simpledialog.dart';
import '../widgets/hs_kit.dart';
import 'quantum_routing.dart';
import 'quantum_status.dart';
import 'upgrade_plan.dart';
import 'upgrade_runner.dart';
import 'wallet_upgrade_env.dart';

/// "Make your wallet quantum-safe": one button that moves every coin from the
/// wallet's standard addresses to its own quantum-safe address, in as many
/// rounds as it takes. An optional amount sits under "More options".
class QuantumUpgradeDialog extends ConsumerStatefulWidget {
  const QuantumUpgradeDialog({super.key});

  @override
  ConsumerState<QuantumUpgradeDialog> createState() =>
      _QuantumUpgradeDialogState();
}

String _count(int n) => n
    .toString()
    .replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},');

/// "1.5" or "1,5" -> sompi; null when empty or not a positive number.
BigInt? parseUpgradeAmount(String text) {
  final t = text.trim().replaceAll(',', '.');
  if (t.isEmpty) return null;
  final v = double.tryParse(t);
  if (v == null || v <= 0) return null;
  return BigInt.from((v * 100000000).round());
}

class _QuantumUpgradeDialogState extends ConsumerState<QuantumUpgradeDialog> {
  bool _running = false;
  bool _showMore = false;
  bool _showCoins = false;
  final Set<String> _chosen = {};
  UpgradeProgress? _progress;
  QuantumUpgradeRunner? _runner;
  String? _setupError;
  // The coins chosen on the first press: Stop then Continue must finish THAT
  // set, not choose again (an amount would otherwise grow).
  UpgradeTarget? _target;
  final _pacer = CompoundPacer();
  final _amount = TextEditingController();

  @override
  void dispose() {
    _runner?.stop();
    _amount.dispose();
    KeepAwake.off();
    super.dispose();
  }

  Future<void> _start() async {
    final l10n = l10nOf(context);
    final authUtil = ref.read(authUtilProvider);
    final message = l10n.upgradeQuantumTitle;
    final ok = await authUtil.authenticate(context, message, message);
    if (!ok || !mounted) return;

    final log = ref.read(loggerProvider);
    final feeds = ref.read(liveFeedsHoldersProvider.notifier);
    final txNotifier = ref.read(txNotifierProvider);
    setState(() {
      _running = true;
      _setupError = null;
      _progress = null;
    });
    await KeepAwake.on();
    try {
      // 1. the quantum-safe addresses (made from the seed, so it needs the
      //    unlocked wallet): create the pool if the wallet has none yet.
      try {
        final notifier = ref.read(addressNotifierProvider);
        await setQuantumOptOut(ref.read(settingsRepositoryProvider),
            ref.read(walletProvider).wid, false);
        if (notifier.hasQuantum) {
          await ensureQuantumPool(
            auth: ref.read(walletAuthProvider.notifier),
            addresses: notifier,
            network: ref.read(networkProvider),
          );
        } else {
          // First time (or setup could not reach the node): make the pool and
          // look for funds already on it, so nothing is missed.
          await enableQuantumWithDiscovery(
            auth: ref.read(walletAuthProvider.notifier),
            addresses: notifier,
            network: ref.read(networkProvider),
            client: ref.read(hoosatClientProvider),
            api: ref.read(HoosatApiServiceProvider),
          );
        }
      } catch (e, st) {
        log.e('Quantum pool setup failed', error: e, stackTrace: st);
        if (mounted) setState(() => _setupError = l10n.upgradeQuantumSetupFailed);
        return;
      }

      // 2. decide ONCE which coins to move (kept for Continue).
      var target = _target;
      if (target == null || target.isEmpty) {
        final amount = parseUpgradeAmount(_amount.text);
        // chosen coins win over an amount; neither means everything
        final selection = _chosen.isNotEmpty
            ? UpgradeSelection.coins({..._chosen})
            : amount == null
                ? const UpgradeSelection.all()
                : UpgradeSelection.amount(amount);
        target = chooseUpgradeTarget(ref.read(liveUtxosProvider), selection);
        _target = target;
      }
      // Nothing to move (an empty wallet, or only quantum-safe coins): the
      // addresses are ready, which is all that was needed.
      if (target.isEmpty) {
        if (mounted) {
          setState(() => _progress = UpgradeProgress(
                phase: UpgradePhase.done,
                round: 0,
                coinsAtStart: 0,
                coinsLeft: 0,
                sent: 0,
                total: 0,
                message: l10n.upgradeQuantumReadyNothing,
              ));
        }
        return;
      }

      // 3. work out where each chosen coin goes: Main's coins to Main
      //    (quantum-safe), a standard account's coins to the quantum-safe
      //    account with the same name (made the first time).
      final notifier = ref.read(addressNotifierProvider);
      final accountsNotifier = ref.read(walletAccountsProvider.notifier);
      final chosen = [
        for (final u in ref.read(liveUtxosProvider))
          if (target.keys.contains(coinKey(u))) u
      ];
      final standardAccounts = {
        for (final a in ref.read(walletAccountsProvider).accounts)
          if (!isQuantumAddressString(a.address)) a.address: a.label
      };
      final destinations = await routeUpgrade(
        coins: chosen,
        standardAccountAddresses: standardAccounts.keys.toSet(),
        // asked AFTER the accounts are made (see routeUpgrade)
        mainDestination: () async =>
            ref.read(addressNotifierProvider).quantumReceiveAddress?.encoded,
        quantumAccountFor: (standardAddress) async {
          final label = standardAccounts[standardAddress]!;
          final existing = ref
              .read(walletAccountsProvider)
              .accounts
              .where((a) =>
                  isQuantumAddressString(a.address) &&
                  a.label.toLowerCase() == label.toLowerCase())
              .firstOrNull;
          if (existing != null) {
            if (existing.archived) {
              await accountsNotifier.restoreAccount(existing.address);
            }
            return existing.address;
          }
          final fresh = await notifier.takeQuantumAccountAddress();
          if (fresh == null) return null;
          await accountsNotifier.addAccount(
              address: fresh.encoded, label: label);
          return fresh.encoded;
        },
      );
      if (destinations.isEmpty) {
        if (mounted) setState(() => _setupError = l10n.upgradeQuantumSetupFailed);
        return;
      }

      // 4. move them.
      final runner = QuantumUpgradeRunner(
        WalletQuantumUpgradeEnv(ref, alive: () => mounted),
        destinations: destinations,
        pacer: _pacer,
      );
      _runner = runner;
      feeds.pauseFeeds();
      await for (final p in runner.run()) {
        if (!mounted) {
          runner.stop();
          break;
        }
        setState(() => _progress = p);
      }
    } catch (e, st) {
      log.e('Quantum upgrade failed', error: e, stackTrace: st);
      if (mounted) UIUtil.showSnackbar(friendlyError(e), context);
    } finally {
      feeds.resumeFeeds();
      txNotifier.reload().catchError((_) {});
      await KeepAwake.off();
      if (mounted) {
        setState(() => _running = false);
        final last = _progress;
        if (last != null && last.phase == UpgradePhase.done) {
          UIUtil.showSnackbar(l10n.upgradeQuantumDone, context);
        }
      }
    }
  }

  String _blockedText(String? reason) {
    final l10n = l10nOf(context);
    switch (reason) {
      case 'passphrase':
        return l10n.upgradeQuantumBlockedPassphrase;
      case 'viewOnly':
        return l10n.upgradeQuantumBlockedViewOnly;
      default:
        return l10n.upgradeQuantumBlockedLegacy;
    }
  }

  /// The standard-address coins worth moving (not in an account), largest
  /// first, as a short list to tick. Shows the 100 largest.
  Widget _buildCoinPicker(String symbol) {
    final styles = ref.watch(stylesProvider);
    final coins = [
      for (final u in ref.watch(liveUtxosProvider))
        if (isClassicCoin(u) && isWorthMoving(u)) u
    ]..sort((a, b) => b.utxoEntry.amount.compareTo(a.utxoEntry.amount));
    final shown = coins.take(100).toList();
    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 220),
      child: ListView(
        shrinkWrap: true,
        children: [
          for (final u in shown)
            CheckboxListTile(
              key: Key('coin-${coinKey(u)}'),
              dense: true,
              value: _chosen.contains(coinKey(u)),
              onChanged: (v) => setState(() {
                if (v == true) {
                  _chosen.add(coinKey(u));
                } else {
                  _chosen.remove(coinKey(u));
                }
              }),
              title: Text(
                '${NumberUtil.formatedAmount(Amount.raw(u.utxoEntry.amount))} $symbol',
                style: styles.textStyleParagraph,
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);
    final status = ref.watch(quantumStatusProvider);
    final symbol = ref.watch(kasSymbolProvider);
    final progress = _progress;
    final finishedNotDone = progress != null &&
        progress.finished &&
        progress.phase != UpgradePhase.done;

    final canPress = !_running &&
        (status.offersUpgrade || finishedNotDone) &&
        status.kind != QuantumStatusKind.unavailable;

    return AppAlertDialog(
      title: Text(l10n.upgradeQuantumTitle, style: styles.textStyleDialogHeader),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (status.kind == QuantumStatusKind.unavailable)
              Text(_blockedText(status.blockedReason),
                  key: const Key('upgrade-blocked'),
                  style: styles.textStyleParagraph)
            else ...[
              Text(l10n.upgradeQuantumExplain, style: styles.textStyleParagraph),
              const SizedBox(height: 12),
              if (status.standardCoins > 0)
                Text(
                  l10n.upgradeQuantumStandardCoins(
                    _count(status.standardCoins),
                    NumberUtil.formatedAmount(Amount.raw(status.standardTotal)),
                    symbol,
                  ),
                  key: const Key('upgrade-standard-coins'),
                  style: styles.textStyleSettingItemHeader,
                ),
              if (status.quantumCoins > 0) ...[
                const SizedBox(height: 4),
                Text(
                  l10n.upgradeQuantumSafeCoins(_count(status.quantumCoins)),
                  style: styles.textStyleSettingItemHeader,
                ),
              ],
              if (status.kind == QuantumStatusKind.allSafe && progress == null) ...[
                const SizedBox(height: 8),
                Text(l10n.upgradeQuantumAllSafe, style: styles.textStyleParagraph),
              ],
              if (ref.watch(walletAccountsProvider).accounts.isNotEmpty &&
                  status.offersUpgrade) ...[
                const SizedBox(height: 8),
                Text(l10n.upgradeQuantumAccountsNote,
                    style: styles.textStyleParagraph),
              ],
              if (status.offersUpgrade || _running) ...[
                const SizedBox(height: 10),
                Text(l10n.upgradeQuantumFee(symbol), style: styles.textStyleParagraph),
                const SizedBox(height: 4),
                Text(l10n.upgradeQuantumKeepOpen, style: styles.textStyleParagraph),
              ],
              if (status.offersUpgrade && !_running && progress == null) ...[
                const SizedBox(height: 8),
                InkWell(
                  key: const Key('upgrade-more-options'),
                  onTap: () => setState(() => _showMore = !_showMore),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Text(
                      l10n.upgradeQuantumMoreOptions,
                      style: styles.textStyleSettingItemHeader,
                    ),
                  ),
                ),
                if (_showMore) ...[
                  TextField(
                    key: const Key('upgrade-amount'),
                    controller: _amount,
                    enabled: _chosen.isEmpty,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration:
                        InputDecoration(labelText: l10n.upgradeQuantumAmountLabel),
                  ),
                  InkWell(
                    key: const Key('upgrade-choose-coins'),
                    onTap: () => setState(() => _showCoins = !_showCoins),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        _chosen.isEmpty
                            ? l10n.upgradeQuantumChooseCoins
                            : l10n.upgradeQuantumCoinsChosen(_count(_chosen.length)),
                        style: styles.textStyleSettingItemHeader,
                      ),
                    ),
                  ),
                  if (_showCoins) _buildCoinPicker(symbol),
                ],
              ],
            ],
            if (_setupError != null) ...[
              const SizedBox(height: 12),
              Text(_setupError!, style: styles.textStyleParagraph),
            ],
            if (progress != null) ...[
              const SizedBox(height: 16),
              HsProgressBar(
                value: _running || progress.finished ? progress.fraction : null,
              ),
              const SizedBox(height: 8),
              Text(
                progress.message +
                    (progress.waitSeconds > 0
                        ? ' (${progress.waitSeconds ~/ 60}:${(progress.waitSeconds % 60).toString().padLeft(2, '0')})'
                        : ''),
                key: const Key('upgrade-progress-message'),
                style: styles.textStyleParagraph,
              ),
              if (_running && progress.coinsAtStart > 0) ...[
                const SizedBox(height: 4),
                Text(
                  l10n.upgradeQuantumProgress(
                    _count(progress.coinsLeft),
                    _count(progress.coinsAtStart),
                  ),
                  style: styles.textStyleParagraph,
                ),
              ],
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          style: styles.dialogButtonStyle,
          onPressed: () => appRouter.pop(context),
          child: Text(l10n.closeUppercased, style: styles.textStyleDialogOptions),
        ),
        if (status.kind != QuantumStatusKind.unavailable)
          if (_running)
            TextButton(
              style: styles.dialogButtonStyle,
              onPressed: () => _runner?.stop(),
              child: Text(l10n.upgradeQuantumStop.toUpperCase(),
                  style: styles.textStyleDialogOptions),
            )
          else
            TextButton(
              key: const Key('upgrade-button'),
              style: styles.dialogButtonStyle,
              onPressed: canPress ? _start : null,
              child: Text(
                (finishedNotDone
                        ? l10n.upgradeQuantumContinue
                        : l10n.upgradeQuantumButton)
                    .toUpperCase(),
                style: styles.textStyleDialogOptions,
              ),
            ),
      ],
    );
  }
}
