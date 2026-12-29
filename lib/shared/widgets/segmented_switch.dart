import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

import 'app_card.dart';

/// Two or three equal segments in a white pill; the selected one is graphite.
class SegmentedSwitch extends StatelessWidget {
  const SegmentedSwitch({
    super.key,
    required this.labels,
    required this.selected,
    required this.onChanged,
  });

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: palette.surfaceContainerLowest,
        borderRadius: AppRadius.borderFull,
        boxShadow: AppShadows.soft,
      ),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++)
            Expanded(
              child: Semantics(
                button: true,
                selected: i == selected,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onChanged(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: i == selected ? palette.graphite : null,
                      borderRadius: AppRadius.borderFull,
                    ),
                    child: Text(
                      labels[i],
                      style: AppTypography.labelLg.copyWith(
                        fontWeight: FontWeight.w600,
                        color: i == selected
                            ? palette.onPrimary
                            : palette.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
