import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/utilities/money.dart';
import 'package:verdaunt_app/features/dashboard/domain/documents.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// "Label ............ value" row.
class DocumentDetailRow extends StatelessWidget {
  const DocumentDetailRow({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: AppTypography.bodyMd.copyWith(color: context.palette.outline),
        ),
        const SizedBox(width: AppSpacing.gutterSm),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}

/// Line items followed by a bold total, above a hairline.
class DocumentLines extends StatelessWidget {
  const DocumentLines({
    super.key,
    required this.lines,
    required this.total,
    required this.totalLabel,
    this.showQuantities = false,
  });

  final List<DocumentLine> lines;
  final int total;
  final String totalLabel;
  final bool showQuantities;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: context.palette.surfaceContainer),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final line in lines) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        line.title,
                        style: AppTypography.bodyMd.copyWith(
                          fontWeight: showQuantities
                              ? FontWeight.w500
                              : FontWeight.w400,
                        ),
                      ),
                      if (showQuantities && line.quantityLabel != null)
                        Text(
                          line.quantityLabel!,
                          style: AppTypography.bodySm.copyWith(
                            color: context.palette.outline,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Text(formatNaira(line.total), style: AppTypography.bodyMd),
              ],
            ),
            const SizedBox(height: 10),
          ],
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    totalLabel,
                    style: AppTypography.bodyLg.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  formatNaira(total),
                  style: AppTypography.bodyLg.copyWith(
                    fontWeight: FontWeight.w600,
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

/// Seller mark, name and thank-you line along the bottom of a receipt.
class BusinessFooter extends StatelessWidget {
  const BusinessFooter({super.key, required this.business});

  final DocumentBusiness business;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppAvatar(initials: business.initials, size: 32, dark: true),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                business.name,
                style: AppTypography.bodyMd.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (business.footnote != null)
                Text(
                  business.footnote!,
                  style: AppTypography.bodySm.copyWith(
                    color: context.palette.outline,
                  ),
                ),
            ],
          ),
        ),
        Text(
          'verdaunt',
          style: AppTypography.bodySm.copyWith(
            fontFamily: AppTypography.fontFamilyDisplay,
            fontWeight: FontWeight.w600,
            color: context.palette.outline,
          ),
        ),
      ],
    );
  }
}
