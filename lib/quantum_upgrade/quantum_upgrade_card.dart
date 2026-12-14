import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_providers.dart';
import '../l10n/l10n.dart';
import '../util/ui_util.dart';
import '../widgets/app_simpledialog.dart';
import 'quantum_status.dart';
import 'quantum_upgrade_dialog.dart';

/// Opens the upgrade dialog (after the usual check for a send still pending).
Future<void> openQuantumUpgrade(BuildContext context, WidgetRef ref) async {
  final (:cont, rbf: _) = await UIUtil.checkForPendingTx(context, ref: ref);
  if (cont && context.mounted) {
    showAppDialog(
      context: context,
      builder: (_) => const QuantumUpgradeDialog(),
    );
  }
}

/// The home screen card: shown only when there is something to do (the wallet
/// can be quantum-safe and still has coins on standard addresses, or has no
/// quantum-safe address yet).
class QuantumUpgradeCard extends ConsumerWidget {
  const QuantumUpgradeCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(quantumStatusProvider);
    if (!status.offersUpgrade) return const SizedBox.shrink();
    final theme = ref.watch(themeProvider);
    final l10n = l10nOf(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 0),
      child: InkWell(
        key: const Key('quantum-upgrade-card'),
        borderRadius: BorderRadius.circular(20),
        onTap: () => openQuantumUpgrade(context, ref),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: theme.backgroundDark,
            border: Border.all(color: theme.primary45),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Icon(Icons.verified_user, color: theme.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.upgradeQuantumTitle,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: theme.text,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      l10n.upgradeQuantumCardText,
                      style: TextStyle(fontSize: 12, color: theme.text60),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                l10n.upgradeQuantumButton.toUpperCase(),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: theme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
