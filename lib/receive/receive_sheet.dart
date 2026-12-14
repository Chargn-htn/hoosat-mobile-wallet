import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../app_providers.dart';
import '../hoosat/hoosat.dart';
import '../l10n/l10n.dart';
import '../send_sheet/account_address_widget.dart';
import '../util/ui_util.dart';
import '../wallet_address/address_selection_sheet.dart';
import '../wallet_address/wallet_address.dart';
import '../widgets/buttons/primary_outline_button.dart';
import '../widgets/qr_code_widget.dart';
import '../widgets/sheet_handle.dart';
import '../widgets/sheet_header_button.dart';
import '../widgets/sheet_util.dart';
import '../widgets/tap_outside_unfocus.dart';
import 'receive_amount_field.dart';
import 'share_card.dart';

class ReceiveSheet extends HookConsumerWidget {
  const ReceiveSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final l10n = l10nOf(context);

    final receiveAddress = ref.watch(shownReceiveAddressProvider);
    final hasQuantum = ref.watch(quantumReceiveAddressProvider) != null;
    final useStandard = ref.watch(receiveUseStandardProvider);
    final isQuantumShown = receiveAddress.type.isQuantum;
    final address = receiveAddress.encoded;
    final amount = ref.watch(amountProvider);

    final hoosatUri =
        HoosatUri(address: receiveAddress.address, amount: amount);

    final shareCardKey = useRef(GlobalKey());
    final showShareCard = useState(false);

    Future<Uint8List?> _capturePng() async {
      if (shareCardKey.value.currentContext == null) {
        return null;
      }
      RenderRepaintBoundary boundary = shareCardKey.value.currentContext!
          .findRenderObject() as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage(pixelRatio: 5);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      return byteData?.buffer.asUint8List();
    }

    void selectAddress() {
      // The list picks among standard addresses; the quantum-safe one is fixed.
      if (isQuantumShown) return;
      Sheets.showAppHeightNineSheet(
        context: context,
        theme: theme,
        widget: const AddressSelectionSheet(
          addressType: AddressType.receive,
        ),
      );
    }

    Future<void> copyAddress() async {
      try {
        await Clipboard.setData(ClipboardData(text: address));
        UIUtil.showSnackbar(l10n.addressCopied, context);
      } catch (_) {
        UIUtil.showSnackbar(l10n.addressCopiedFailed, context);
      }
    }

    Future<void> copyUri() async {
      try {
        await Clipboard.setData(ClipboardData(text: hoosatUri.toString()));
        UIUtil.showSnackbar(l10n.hoosatUriCopied, context);
      } catch (_) {
        UIUtil.showSnackbar(l10n.hoosatUriCopyFailed, context);
      }
    }

    Future<void> shareAddress() async {
      final lockDisabled = ref.read(lockDisabledProvider.notifier);
      lockDisabled.state = true;

      try {
        showShareCard.value = true;
        await Future.delayed(Duration(milliseconds: 50));
        if (!showShareCard.value) {
          return;
        }
        final byteData = await _capturePng();
        if (byteData != null) {
          final file = await XFile.fromData(
            byteData,
            name: '${address}.png',
            mimeType: 'image/png',
          );
          await SharePlus.instance.share(
            ShareParams(
              files: [XFile(file.path)],
              text: address,
            ),
          );
        } else {
          SharePlus.instance.share(
            ShareParams(
              text: address,
            ),
          );
        }
        showShareCard.value = false;
      } catch (e, st) {
        final log = ref.read(loggerProvider);
        log.e('Failed to share address', error: e, stackTrace: st);
      }

      lockDisabled.state = false;
    }

    return TapOutsideUnfocus(
      child: SafeArea(
        minimum: EdgeInsets.only(
          bottom: MediaQuery.of(context).size.height * 0.035,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(width: 60, height: 60),
                Column(children: [
                  const SheetHandle(),
                  GestureDetector(
                    child: AccountAddressWidget(address: receiveAddress),
                    onTap: selectAddress,
                    onLongPress: copyAddress,
                  ),
                ]),
                Padding(
                  padding: const EdgeInsetsDirectional.only(top: 10, end: 10),
                  child: SheetHeaderButton(
                    icon: Icons.copy,
                    onPressed: copyAddress,
                  ),
                ),
              ],
            ),
            if (hasQuantum) ...[
              const SizedBox(height: 8),
              _QuantumReceiveBanner(
                quantumShown: isQuantumShown,
                useStandard: useStandard,
                onToggle: () => ref
                    .read(receiveUseStandardProvider.notifier)
                    .state = !useStandard,
              ),
            ],
            const SizedBox(height: 20),
            ReceiveAmountField(hint: l10n.optionalLabel),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 20,
                  bottom: 28,
                  left: 20,
                  right: 20,
                ),
                child: Center(
                  child: Stack(
                    children: [
                      Visibility(
                        visible: showShareCard.value,
                        child: Container(
                          child: AppShareCard(globalKey: shareCardKey.value),
                          alignment: const AlignmentDirectional(0, 0),
                        ),
                      ),
                      // This is for hiding the share card
                      Center(
                        child: Container(
                          width: 260,
                          height: 150,
                          color: theme.backgroundDark,
                        ),
                      ),
                      Center(
                        child: QrCodeWidget(
                          data: '$hoosatUri',
                          onTap: copyUri,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            PrimaryOutlineButton(
              margin: const EdgeInsets.symmetric(horizontal: 28),
              title: l10n.addressShare,
              disabled: showShareCard.value,
              onPressed: shareAddress,
            ),
          ],
        ),
      ),
    );
  }
}

/// Under the address: says whether it is quantum-safe, and lets the person
/// switch to a standard address for someone who cannot pay a quantum-safe one.
class _QuantumReceiveBanner extends ConsumerWidget {
  const _QuantumReceiveBanner({
    required this.quantumShown,
    required this.useStandard,
    required this.onToggle,
  });

  final bool quantumShown;
  final bool useStandard;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final l10n = l10nOf(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                quantumShown ? Icons.verified_user : Icons.warning_amber_rounded,
                size: 16,
                color: quantumShown ? theme.success : theme.primary,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  quantumShown ? l10n.quantumSafeBadge : l10n.receiveUseStandard,
                  key: const Key('receive-quantum-badge'),
                  style: TextStyle(
                    color: theme.text,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            quantumShown ? l10n.receiveQuantumNote : l10n.receiveStandardWarning,
            textAlign: TextAlign.center,
            style: TextStyle(color: theme.text60, fontSize: 12),
          ),
          TextButton(
            key: const Key('receive-quantum-toggle'),
            style: TextButton.styleFrom(foregroundColor: theme.primary),
            onPressed: onToggle,
            child: Text(
              useStandard ? l10n.receiveUseQuantum : l10n.receiveUseStandard,
            ),
          ),
        ],
      ),
    );
  }
}
