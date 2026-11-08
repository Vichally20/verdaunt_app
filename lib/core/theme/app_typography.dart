import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Type scale for Luminous Alabaster Wealth.
///
/// Manrope carries editorial headers and balances. Inter carries body copy
/// and labels. Letter-spacing is converted from `em` to logical pixels.
/// Color is applied by [AppTextExtension] so the same metrics work in both themes.
abstract final class AppTypography {
  static const String fontFamilyDisplay = 'Manrope';
  static const String fontFamilyBody = 'Inter';

  /// Default family for unspecified text. Body copy is Inter.
  static const String fontFamily = fontFamilyBody;

  /// `display-lg` — Manrope 40 / 300 / 48 / -0.03em.
  static const TextStyle displayLg = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 40,
    fontWeight: FontWeight.w300,
    height: 48 / 40,
    letterSpacing: -1.2,
  );

  /// `headline-lg` — Manrope 32 / 400 / 40 / -0.02em.
  static const TextStyle headlineLg = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 32,
    fontWeight: FontWeight.w400,
    height: 40 / 32,
    letterSpacing: -0.64,
  );

  /// `headline-lg-mobile` — Manrope 26 / 400 / 34 / -0.02em.
  static const TextStyle headlineLgMobile = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 26,
    fontWeight: FontWeight.w400,
    height: 34 / 26,
    letterSpacing: -0.52,
  );

  /// `headline-md` — Manrope 22 / 500 / 28 / -0.01em.
  static const TextStyle headlineMd = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 22,
    fontWeight: FontWeight.w500,
    height: 28 / 22,
    letterSpacing: -0.22,
  );

  /// `headline-sm` — Manrope 18 / 600 / 24.
  static const TextStyle headlineSm = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
  );

  /// `body-lg` — Inter 16 / 400 / 24 / -0.01em.
  static const TextStyle bodyLg = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
    letterSpacing: -0.16,
  );

  /// `body-md` — Inter 14 / 400 / 20.
  static const TextStyle bodyMd = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
  );

  /// `body-sm` — Inter 12 / 400 / 16.
  static const TextStyle bodySm = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
  );

  /// `label-lg` — Inter 14 / 500 / 20 / 0.01em.
  static const TextStyle labelLg = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 20 / 14,
    letterSpacing: 0.14,
  );

  /// `label-md` — Inter 12 / 500 / 16 / 0.02em.
  static const TextStyle labelMd = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 16 / 12,
    letterSpacing: 0.24,
  );

  /// `label-sm` — Inter 10 / 600 / 14 / 0.04em.
  static const TextStyle labelSm = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 10,
    fontWeight: FontWeight.w600,
    height: 14 / 10,
    letterSpacing: 0.4,
  );

  // Names still used by existing screens.
  static const TextStyle micro = labelSm;
  static const TextStyle caption = bodySm;
  static const TextStyle section = labelMd;
  static const TextStyle body = bodySm;
  static const TextStyle label = labelMd;
  static const TextStyle bodyMedium = bodyMd;
  static const TextStyle title = labelLg;
  static const TextStyle wordmark = headlineSm;
  static const TextStyle amount = headlineLgMobile;

  /// Positive amounts. Income green, label size.
  static const TextStyle money = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    letterSpacing: 0.24,
    color: AppColors.income,
  );
}

/// Themed text styles. Headlines and body use `onSurface`; labels use
/// `onSurfaceVariant`.
class AppTextExtension extends ThemeExtension<AppTextExtension> {
  final TextStyle displayLg;
  final TextStyle headlineLg;
  final TextStyle headlineLgMobile;
  final TextStyle headlineMd;
  final TextStyle headlineSm;
  final TextStyle bodyLg;
  final TextStyle bodyMd;
  final TextStyle bodySm;
  final TextStyle labelLg;
  final TextStyle labelMd;
  final TextStyle labelSm;

  const AppTextExtension({
    required this.displayLg,
    required this.headlineLg,
    required this.headlineLgMobile,
    required this.headlineMd,
    required this.headlineSm,
    required this.bodyLg,
    required this.bodyMd,
    required this.bodySm,
    required this.labelLg,
    required this.labelMd,
    required this.labelSm,
  });

  static final AppTextExtension light = AppTextExtension.colored(
    onSurface: AppColors.onSurface,
    onSurfaceVariant: AppColors.onSurfaceVariant,
  );

  static final AppTextExtension dark = AppTextExtension.colored(
    onSurface: AppDarkColors.onSurface,
    onSurfaceVariant: AppDarkColors.onSurfaceVariant,
  );

  factory AppTextExtension.colored({
    required Color onSurface,
    required Color onSurfaceVariant,
  }) {
    return AppTextExtension(
      displayLg: AppTypography.displayLg.copyWith(color: onSurface),
      headlineLg: AppTypography.headlineLg.copyWith(color: onSurface),
      headlineLgMobile: AppTypography.headlineLgMobile.copyWith(
        color: onSurface,
      ),
      headlineMd: AppTypography.headlineMd.copyWith(color: onSurface),
      headlineSm: AppTypography.headlineSm.copyWith(color: onSurface),
      bodyLg: AppTypography.bodyLg.copyWith(color: onSurface),
      bodyMd: AppTypography.bodyMd.copyWith(color: onSurface),
      bodySm: AppTypography.bodySm.copyWith(color: onSurface),
      labelLg: AppTypography.labelLg.copyWith(color: onSurfaceVariant),
      labelMd: AppTypography.labelMd.copyWith(color: onSurfaceVariant),
      labelSm: AppTypography.labelSm.copyWith(color: onSurfaceVariant),
    );
  }

  @override
  ThemeExtension<AppTextExtension> copyWith({
    TextStyle? displayLg,
    TextStyle? headlineLg,
    TextStyle? headlineLgMobile,
    TextStyle? headlineMd,
    TextStyle? headlineSm,
    TextStyle? bodyLg,
    TextStyle? bodyMd,
    TextStyle? bodySm,
    TextStyle? labelLg,
    TextStyle? labelMd,
    TextStyle? labelSm,
  }) {
    return AppTextExtension(
      displayLg: displayLg ?? this.displayLg,
      headlineLg: headlineLg ?? this.headlineLg,
      headlineLgMobile: headlineLgMobile ?? this.headlineLgMobile,
      headlineMd: headlineMd ?? this.headlineMd,
      headlineSm: headlineSm ?? this.headlineSm,
      bodyLg: bodyLg ?? this.bodyLg,
      bodyMd: bodyMd ?? this.bodyMd,
      bodySm: bodySm ?? this.bodySm,
      labelLg: labelLg ?? this.labelLg,
      labelMd: labelMd ?? this.labelMd,
      labelSm: labelSm ?? this.labelSm,
    );
  }

  @override
  ThemeExtension<AppTextExtension> lerp(
    covariant ThemeExtension<AppTextExtension>? other,
    double t,
  ) {
    if (other is! AppTextExtension) return this;
    return AppTextExtension(
      displayLg: TextStyle.lerp(displayLg, other.displayLg, t)!,
      headlineLg: TextStyle.lerp(headlineLg, other.headlineLg, t)!,
      headlineLgMobile: TextStyle.lerp(
        headlineLgMobile,
        other.headlineLgMobile,
        t,
      )!,
      headlineMd: TextStyle.lerp(headlineMd, other.headlineMd, t)!,
      headlineSm: TextStyle.lerp(headlineSm, other.headlineSm, t)!,
      bodyLg: TextStyle.lerp(bodyLg, other.bodyLg, t)!,
      bodyMd: TextStyle.lerp(bodyMd, other.bodyMd, t)!,
      bodySm: TextStyle.lerp(bodySm, other.bodySm, t)!,
      labelLg: TextStyle.lerp(labelLg, other.labelLg, t)!,
      labelMd: TextStyle.lerp(labelMd, other.labelMd, t)!,
      labelSm: TextStyle.lerp(labelSm, other.labelSm, t)!,
    );
  }
}
