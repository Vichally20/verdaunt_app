import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

enum ChipTone { neutral, positive, warning, negative, dark }

/// Small tinted status pill: "Paid", "Ready to pay", "+18%".
class StatusChip extends StatelessWidget {
  const StatusChip({
    super.key,
    required this.label,
    this.tone = ChipTone.neutral,
    this.dot = false,
    this.icon,
  });

  final String label;
  final ChipTone tone;
  final bool dot;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final (fill, ink) = chipColors(context, tone);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: AppRadius.borderFull,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(color: ink, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
          ] else if (icon != null) ...[
            Icon(icon, size: 12, color: ink),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelMd.copyWith(
                color: ink,
                fontWeight: FontWeight.w600,
                letterSpacing: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

(Color, Color) chipColors(BuildContext context, ChipTone tone) {
  return switch (tone) {
    ChipTone.neutral => (
      context.palette.surfaceContainer,
      context.palette.onSurfaceVariant,
    ),
    ChipTone.positive => (context.palette.incomeFill, context.palette.income),
    ChipTone.warning => (
      context.palette.tertiaryFixed,
      context.palette.onTertiaryFixedVariant,
    ),
    ChipTone.negative => (context.palette.expenseFill, context.palette.expense),
    ChipTone.dark => (context.palette.graphite, context.palette.onPrimary),
  };
}

/// Horizontal single-select pill row. Selected pill is graphite.
class FilterPills<T> extends StatelessWidget {
  const FilterPills({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
    required this.labelOf,
    this.countOf,
    this.padding = const EdgeInsets.symmetric(horizontal: AppSpacing.margin),
  });

  final List<T> options;
  final T selected;
  final ValueChanged<T> onSelected;
  final String Function(T) labelOf;
  final int? Function(T)? countOf;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    // A handful of options, so build them all rather than lazily.
    return SingleChildScrollView(
      padding: padding,
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final option in options) ...[
            if (option != options.first) const SizedBox(width: 8),
            _pill(context, option),
          ],
        ],
      ),
    );
  }

  Widget _pill(BuildContext context, T option) {
    final active = option == selected;
    final count = countOf?.call(option);
    return SizedBox(
      height: 40,
      child: Material(
        color: active
            ? context.palette.graphite
            : context.palette.surfaceContainerLowest,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => onSelected(option),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    labelOf(option),
                    style: AppTypography.labelLg.copyWith(
                      color: active
                          ? context.palette.onPrimary
                          : context.palette.onSurface,
                    ),
                  ),
                  if (count != null) ...[
                    const SizedBox(width: 6),
                    Text(
                      '$count',
                      style: AppTypography.labelLg.copyWith(
                        color: active
                            ? context.palette.onPrimaryContainer
                            : context.palette.outline,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
