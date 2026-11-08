import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, right: 4),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTypography.headlineSm)),
          if (actionLabel != null)
            InkWell(
              onTap: onAction,
              borderRadius: AppRadius.borderFull,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                child: Text(
                  actionLabel!,
                  style: AppTypography.labelLg.copyWith(
                    color: context.palette.outline,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Small uppercase caption above a figure or group.
class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: AppTypography.labelSm.copyWith(
        color: color ?? context.palette.outline,
        letterSpacing: 1.2,
      ),
    );
  }
}
