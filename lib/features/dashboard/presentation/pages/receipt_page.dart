import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/utilities/money.dart';
import 'package:verdaunt_app/features/dashboard/data/documents_local_datasource.dart';
import 'package:verdaunt_app/features/dashboard/domain/documents.dart';
import 'package:verdaunt_app/features/dashboard/presentation/widgets/document_parts.dart';
import 'package:verdaunt_app/features/dashboard/presentation/widgets/ticket_card.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// Shareable payment receipt. Pass a [Receipt] as the route argument.
class ReceiptPage extends StatefulWidget {
  const ReceiptPage({super.key, this.receipt});

  final Receipt? receipt;

  @override
  State<ReceiptPage> createState() => _ReceiptPageState();
}

class _ReceiptPageState extends State<ReceiptPage> {
  final _captureKey = GlobalKey();

  late final Receipt _receipt =
      widget.receipt ??
      switch (Get.arguments) {
        final Receipt receipt => receipt,
        _ => const DocumentsLocalDatasource().demoReceipt(),
      };

  late final _share = DocumentShare(
    captureKey: _captureKey,
    fileStem: _receipt.fileStem,
  );

  void _openShareSheet() {
    DocumentShareSheet.show(
      context,
      title: 'Share receipt',
      options: [
        ShareOption(
          label: 'WhatsApp',
          icon: Icons.chat_bubble_outline_rounded,
          color: shareGreen,
          iconColor: Colors.white,
          onTap: () => _share.shareImage(context, text: _receipt.shareText),
        ),
        ShareOption(
          label: 'Copy text',
          icon: Icons.notes_rounded,
          onTap: () => DocumentShare.copy(context, _receipt.shareText),
        ),
        ShareOption(
          label: 'Image',
          icon: Icons.image_outlined,
          onTap: () => _share.shareImage(context),
        ),
        ShareOption(
          label: 'PDF',
          icon: Icons.picture_as_pdf_outlined,
          onTap: () => _share.sharePdf(context),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: BrandBackdrop(
        child: SafeArea(
          child: Column(
            children: [
              const ScreenHeader(
                title: 'Receipt',
                backIcon: Icons.close_rounded,
                backTooltip: 'Close',
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: DocumentFrame.outerInset,
                    vertical: AppSpacing.sm,
                  ),
                  child: DocumentFrame(
                    captureKey: _captureKey,
                    child: _ReceiptCard(receipt: _receipt),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.margin,
                  AppSpacing.sm,
                  AppSpacing.margin,
                  AppSpacing.md,
                ),
                child: DocumentActionBar(
                  secondary: AppButton(
                    label: 'Save PDF',
                    icon: Icons.download_rounded,
                    variant: AppButtonVariant.secondary,
                    expand: true,
                    onPressed: () => _share.sharePdf(context),
                  ),
                  primary: AppButton(
                    label: 'Share receipt',
                    icon: Icons.ios_share_rounded,
                    expand: true,
                    onPressed: _openShareSheet,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReceiptCard extends StatelessWidget {
  const _ReceiptCard({required this.receipt});

  final Receipt receipt;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return TicketCard(
      header: Padding(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
        child: Column(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: palette.incomeFill,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.check_rounded, size: 26, color: palette.income),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Payment received',
              style: AppTypography.bodyMd.copyWith(color: palette.outline),
            ),
            const SizedBox(height: 6),
            Text(formatNaira(receipt.total), style: AppTypography.displayLg),
            const SizedBox(height: 6),
            Text(
              receipt.paidAtLabel,
              style: AppTypography.bodySm.copyWith(color: palette.outline),
            ),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DocumentDetailRow(label: 'From', value: receipt.customer),
                const SizedBox(height: AppSpacing.gutterSm),
                DocumentDetailRow(label: 'Method', value: receipt.method),
                const SizedBox(height: AppSpacing.gutterSm),
                DocumentDetailRow(label: 'Reference', value: receipt.reference),
                const SizedBox(height: AppSpacing.margin),
                DocumentLines(
                  lines: receipt.lines,
                  total: receipt.total,
                  totalLabel: 'Total paid',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.margin),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: AppSpacing.md,
            ),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: palette.surfaceContainer)),
            ),
            child: BusinessFooter(business: receipt.business),
          ),
        ],
      ),
    );
  }
}
