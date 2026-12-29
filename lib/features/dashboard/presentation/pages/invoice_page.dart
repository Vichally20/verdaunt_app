import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:verdaunt_app/core/routes/modules/dashboard_routes.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/utilities/money.dart';
import 'package:verdaunt_app/features/dashboard/data/documents_local_datasource.dart';
import 'package:verdaunt_app/features/dashboard/domain/documents.dart';
import 'package:verdaunt_app/features/dashboard/presentation/widgets/document_parts.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// Shareable invoice, paid by bank transfer or payment link.
/// Pass an [Invoice] as the route argument.
class InvoicePage extends StatefulWidget {
  const InvoicePage({super.key, this.invoice});

  final Invoice? invoice;

  @override
  State<InvoicePage> createState() => _InvoicePageState();
}

class _InvoicePageState extends State<InvoicePage> {
  final _captureKey = GlobalKey();
  final _source = const DocumentsLocalDatasource();

  late final Invoice _invoice =
      widget.invoice ??
      switch (Get.arguments) {
        final Invoice invoice => invoice,
        _ => _source.demoInvoice(),
      };

  late final _share = DocumentShare(
    captureKey: _captureKey,
    fileStem: _invoice.fileStem,
  );

  void _openShareSheet() {
    final payment = _invoice.payment;
    DocumentShareSheet.show(
      context,
      title: 'Send invoice',
      subtitle: '${_invoice.customer} · ${formatNaira(_invoice.total)}',
      options: [
        ShareOption(
          label: 'WhatsApp',
          icon: Icons.chat_bubble_outline_rounded,
          color: shareGreen,
          iconColor: Colors.white,
          onTap: () => _share.shareImage(context, text: _invoice.shareText),
        ),
        switch (payment) {
          PaymentLinkPayment(:final url) => ShareOption(
            label: 'Copy link',
            icon: Icons.link_rounded,
            onTap: () =>
                DocumentShare.copy(context, url, message: 'Link copied'),
          ),
          BankTransferPayment() => ShareOption(
            label: 'Copy details',
            icon: Icons.notes_rounded,
            onTap: () => DocumentShare.copy(context, _invoice.shareText),
          ),
        },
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

  void _markPaid() {
    Get.offNamed(
      DashboardRoutes.receipt,
      arguments: _source.receiptForInvoice(_invoice),
    );
  }

  @override
  Widget build(BuildContext context) {
    final secondary = switch (_invoice.payment) {
      PaymentLinkPayment(:final url) => CopyPill(
        label: 'Copy link',
        icon: Icons.link_rounded,
        large: true,
        onCopy: () => Clipboard.setData(ClipboardData(text: url)),
      ),
      BankTransferPayment() => AppButton(
        label: 'Mark paid',
        variant: AppButtonVariant.secondary,
        expand: true,
        onPressed: _markPaid,
      ),
    };

    return Scaffold(
      backgroundColor: context.palette.background,
      body: BrandBackdrop(
        child: SafeArea(
          child: Column(
            children: [
              const ScreenHeader(title: 'Invoice'),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: DocumentFrame.outerInset,
                    vertical: AppSpacing.sm,
                  ),
                  child: DocumentFrame(
                    captureKey: _captureKey,
                    child: _InvoiceCard(invoice: _invoice),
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
                  secondary: secondary,
                  primary: AppButton(
                    label: 'Send invoice',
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

class _InvoiceCard extends StatelessWidget {
  const _InvoiceCard({required this.invoice});

  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: palette.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(28),
        boxShadow: AppShadows.floating,
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                AppAvatar(
                  initials: invoice.business.initials,
                  size: 40,
                  dark: true,
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        invoice.business.name,
                        style: AppTypography.bodyLg.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Invoice ${invoice.reference}',
                        style: AppTypography.bodySm.copyWith(
                          color: palette.outline,
                        ),
                      ),
                    ],
                  ),
                ),
                const StatusChip(
                  label: 'Unpaid',
                  tone: ChipTone.warning,
                  dot: true,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.margin),
            Text(
              'Amount due',
              style: AppTypography.bodyMd.copyWith(color: palette.outline),
            ),
            const SizedBox(height: 2),
            Text(formatNaira(invoice.total), style: AppTypography.displayLg),
            const SizedBox(height: AppSpacing.margin),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _Meta(label: 'Billed to', value: invoice.customer),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(
                  child: _Meta(label: 'Issued', value: invoice.issuedLabel),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(
                  child: _Meta(label: 'Due', value: invoice.dueLabel),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.margin),
            DocumentLines(
              lines: invoice.lines,
              total: invoice.total,
              totalLabel: 'Total due',
              showQuantities: true,
            ),
            const SizedBox(height: AppSpacing.margin),
            switch (invoice.payment) {
              final BankTransferPayment bank => _BankDetails(bank: bank),
              final PaymentLinkPayment link => _PaymentLinkPanel(link: link),
            },
          ],
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.bodySm.copyWith(color: context.palette.outline),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

class _BankDetails extends StatelessWidget {
  const _BankDetails({required this.bank});

  final BankTransferPayment bank;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pay to · ${bank.bank}',
                  style: AppTypography.bodySm.copyWith(color: palette.outline),
                ),
                Text(
                  bank.accountNumber,
                  style: AppTypography.bodyLg.copyWith(
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.4,
                  ),
                ),
                Text(
                  bank.accountName,
                  style: AppTypography.bodySm.copyWith(
                    color: palette.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          CopyPill(
            onCopy: () =>
                Clipboard.setData(ClipboardData(text: bank.accountNumber)),
          ),
        ],
      ),
    );
  }
}

class _PaymentLinkPanel extends StatelessWidget {
  const _PaymentLinkPanel({required this.link});

  final PaymentLinkPayment link;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: palette.graphite,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Container(
            width: 92,
            height: 92,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: QrImageView(
              data: link.url,
              padding: EdgeInsets.zero,
              semanticsLabel: 'QR code for the payment link',
              eyeStyle: const QrEyeStyle(
                eyeShape: QrEyeShape.square,
                color: AppColors.onSurface,
              ),
              dataModuleStyle: const QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.square,
                color: AppColors.onSurface,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Scan or tap to pay',
                  style: AppTypography.bodyLg.copyWith(
                    fontWeight: FontWeight.w600,
                    color: palette.onPrimary,
                  ),
                ),
                Text(
                  link.methodsLabel,
                  style: AppTypography.bodySm.copyWith(
                    color: palette.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0x1AFFFFFF),
                    borderRadius: AppRadius.borderFull,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.shield_outlined,
                        size: 12,
                        color: palette.onPrimary,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          'Secure link · expires ${link.expiresLabel}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.labelMd.copyWith(
                            color: palette.onPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
