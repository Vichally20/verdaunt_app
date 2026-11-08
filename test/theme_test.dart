import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

void main() {
  test('palette matches Luminous Alabaster', () {
    expect(AppColors.background, const Color(0xFFFAF9F6));
    expect(AppColors.primary, const Color(0xFF17191B));
    expect(AppColors.graphite, const Color(0xFF2C2D30));
    expect(AppColors.income, const Color(0xFF2E7D52));
    expect(AppColors.expense, const Color(0xFF9E3B3B));
    expect(AppDarkColors.background, const Color(0xFF121412));
    expect(AppTypography.displayLg.fontFamily, 'Manrope');
    expect(AppTypography.bodyLg.fontFamily, 'Inter');
    expect(AppSpacing.margin, 20);
    expect(AppRadius.lg, 32);

    final dark = AppTheme.dark;
    expect(dark.brightness, Brightness.dark);
    expect(dark.extension<AppColorExtension>(), AppColorExtension.dark);
  });
}
