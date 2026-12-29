import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

/// − value + on a soft track. [display] overrides the shown text.
class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.display,
    this.valueColor,
    this.min = 0,
  });

  final int value;
  final ValueChanged<int> onChanged;

  /// What is being counted, for screen readers ("Black · S").
  final String? label;
  final String? display;
  final Color? valueColor;
  final int min;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final name = label == null ? '' : ' $label';

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: palette.surfaceContainer,
        borderRadius: AppRadius.borderFull,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepButton(
            icon: Icons.remove_rounded,
            tooltip: 'Less$name',
            onTap: value > min ? () => onChanged(value - 1) : null,
          ),
          SizedBox(
            width: 40,
            child: Text(
              display ?? '$value',
              textAlign: TextAlign.center,
              style: AppTypography.bodyLg.copyWith(
                fontWeight: FontWeight.w600,
                color: valueColor ?? palette.onSurface,
              ),
            ),
          ),
          _StepButton(
            icon: Icons.add_rounded,
            tooltip: 'More$name',
            onTap: () => onChanged(value + 1),
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.tooltip, this.onTap});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: palette.surfaceContainerLowest,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: 36,
            child: Icon(
              icon,
              size: 18,
              color: onTap == null ? palette.outlineVariant : palette.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
