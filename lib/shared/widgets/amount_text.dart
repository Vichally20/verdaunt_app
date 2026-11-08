import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/utilities/money.dart';

/// Editorial balance: light Manrope figure with a quieter ₦ and decimals.
class AmountText extends StatelessWidget {
  const AmountText(
    this.value, {
    super.key,
    this.size = 44,
    this.decimals = false,
    this.hidden = false,
    this.color,
  });

  final int value;
  final double size;
  final bool decimals;
  final bool hidden;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final color = this.color ?? context.palette.onSurface;
    final figure = TextStyle(
      fontFamily: AppTypography.fontFamilyDisplay,
      fontSize: size,
      fontWeight: FontWeight.w300,
      height: 1.1,
      letterSpacing: -size * 0.03,
      color: color,
    );
    final quiet = figure.copyWith(color: color.withValues(alpha: 0.4));

    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '₦',
              style: quiet.copyWith(fontSize: size * 0.62),
            ),
            TextSpan(text: hidden ? '••••••' : formatThousands(value)),
            if (decimals && !hidden) TextSpan(text: '.00', style: quiet),
          ],
        ),
        style: figure,
        maxLines: 1,
      ),
    );
  }
}
