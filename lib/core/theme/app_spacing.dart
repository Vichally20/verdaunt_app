import 'package:flutter/material.dart';

/// Spacing from the Luminous Alabaster `spacing` tokens.
///
/// `1rem` is 16 logical pixels.
abstract final class AppSpacing {
  static const double gutter = 16;
  static const double gutterSm = 12;
  static const double margin = 20;
  static const double marginLg = 32;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 36;

  /// Primary pill padding: `1rem` vertical, `1.75rem` horizontal.
  static const double buttonPaddingY = 16;
  static const double buttonPaddingX = 28;

  static const double iconButton = 44;
  static const double merchantIcon = 40;
  static const double contentMaxWidth = 680;
  static const double dashboardMaxWidth = 1080;

  // Previous scale names, now on the new steps.
  static const double xxs = xs;
  static const double screen = margin;
}

/// Corner radii from the Luminous Alabaster `rounded` tokens.
abstract final class AppRadius {
  /// `sm: 0.5rem`.
  static const double sm = 8;

  /// `DEFAULT: 1rem`.
  static const double defaultRadius = 16;

  /// `md: 1.5rem`.
  static const double md = 24;

  /// `lg: 2rem`. Standard cards.
  static const double lg = 32;

  /// `xl: 3rem`.
  static const double xl = 48;

  /// `full: 9999px`. Buttons, chips, and docks.
  static const double full = 9999;

  static final BorderRadius borderSm = BorderRadius.circular(sm);
  static final BorderRadius borderDefault = BorderRadius.circular(
    defaultRadius,
  );
  static final BorderRadius borderMd = BorderRadius.circular(md);
  static final BorderRadius borderLg = BorderRadius.circular(lg);
  static final BorderRadius borderXl = BorderRadius.circular(xl);
  static final BorderRadius borderFull = BorderRadius.circular(full);
}

/// Previous radius names. `pill` is the full capsule.
abstract final class AppRadii {
  static const double sm = AppRadius.sm;
  static const double md = AppRadius.md;
  static const double lg = AppRadius.lg;
  static const double pill = AppRadius.full;
}

/// Spacing and radii available from the theme.
class AppSpacingExtension extends ThemeExtension<AppSpacingExtension> {
  final double gutter;
  final double gutterSm;
  final double margin;
  final double marginLg;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double buttonPaddingX;
  final double buttonPaddingY;
  final double iconButton;
  final double merchantIcon;
  final double contentMaxWidth;
  final double dashboardMaxWidth;
  final double radiusSm;
  final double radiusDefault;
  final double radiusMd;
  final double radiusLg;
  final double radiusXl;
  final double radiusFull;

  const AppSpacingExtension({
    required this.gutter,
    required this.gutterSm,
    required this.margin,
    required this.marginLg,
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.buttonPaddingX,
    required this.buttonPaddingY,
    required this.iconButton,
    required this.merchantIcon,
    required this.contentMaxWidth,
    required this.dashboardMaxWidth,
    required this.radiusSm,
    required this.radiusDefault,
    required this.radiusMd,
    required this.radiusLg,
    required this.radiusXl,
    required this.radiusFull,
  });

  static const AppSpacingExtension standard = AppSpacingExtension(
    gutter: AppSpacing.gutter,
    gutterSm: AppSpacing.gutterSm,
    margin: AppSpacing.margin,
    marginLg: AppSpacing.marginLg,
    xs: AppSpacing.xs,
    sm: AppSpacing.sm,
    md: AppSpacing.md,
    lg: AppSpacing.lg,
    xl: AppSpacing.xl,
    buttonPaddingX: AppSpacing.buttonPaddingX,
    buttonPaddingY: AppSpacing.buttonPaddingY,
    iconButton: AppSpacing.iconButton,
    merchantIcon: AppSpacing.merchantIcon,
    contentMaxWidth: AppSpacing.contentMaxWidth,
    dashboardMaxWidth: AppSpacing.dashboardMaxWidth,
    radiusSm: AppRadius.sm,
    radiusDefault: AppRadius.defaultRadius,
    radiusMd: AppRadius.md,
    radiusLg: AppRadius.lg,
    radiusXl: AppRadius.xl,
    radiusFull: AppRadius.full,
  );

  @override
  ThemeExtension<AppSpacingExtension> copyWith({
    double? gutter,
    double? gutterSm,
    double? margin,
    double? marginLg,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? buttonPaddingX,
    double? buttonPaddingY,
    double? iconButton,
    double? merchantIcon,
    double? contentMaxWidth,
    double? dashboardMaxWidth,
    double? radiusSm,
    double? radiusDefault,
    double? radiusMd,
    double? radiusLg,
    double? radiusXl,
    double? radiusFull,
  }) {
    return AppSpacingExtension(
      gutter: gutter ?? this.gutter,
      gutterSm: gutterSm ?? this.gutterSm,
      margin: margin ?? this.margin,
      marginLg: marginLg ?? this.marginLg,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      buttonPaddingX: buttonPaddingX ?? this.buttonPaddingX,
      buttonPaddingY: buttonPaddingY ?? this.buttonPaddingY,
      iconButton: iconButton ?? this.iconButton,
      merchantIcon: merchantIcon ?? this.merchantIcon,
      contentMaxWidth: contentMaxWidth ?? this.contentMaxWidth,
      dashboardMaxWidth: dashboardMaxWidth ?? this.dashboardMaxWidth,
      radiusSm: radiusSm ?? this.radiusSm,
      radiusDefault: radiusDefault ?? this.radiusDefault,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusLg: radiusLg ?? this.radiusLg,
      radiusXl: radiusXl ?? this.radiusXl,
      radiusFull: radiusFull ?? this.radiusFull,
    );
  }

  @override
  ThemeExtension<AppSpacingExtension> lerp(
    covariant ThemeExtension<AppSpacingExtension>? other,
    double t,
  ) {
    if (other is! AppSpacingExtension) return this;
    return AppSpacingExtension(
      gutter: _lerp(gutter, other.gutter, t),
      gutterSm: _lerp(gutterSm, other.gutterSm, t),
      margin: _lerp(margin, other.margin, t),
      marginLg: _lerp(marginLg, other.marginLg, t),
      xs: _lerp(xs, other.xs, t),
      sm: _lerp(sm, other.sm, t),
      md: _lerp(md, other.md, t),
      lg: _lerp(lg, other.lg, t),
      xl: _lerp(xl, other.xl, t),
      buttonPaddingX: _lerp(buttonPaddingX, other.buttonPaddingX, t),
      buttonPaddingY: _lerp(buttonPaddingY, other.buttonPaddingY, t),
      iconButton: _lerp(iconButton, other.iconButton, t),
      merchantIcon: _lerp(merchantIcon, other.merchantIcon, t),
      contentMaxWidth: _lerp(contentMaxWidth, other.contentMaxWidth, t),
      dashboardMaxWidth: _lerp(dashboardMaxWidth, other.dashboardMaxWidth, t),
      radiusSm: _lerp(radiusSm, other.radiusSm, t),
      radiusDefault: _lerp(radiusDefault, other.radiusDefault, t),
      radiusMd: _lerp(radiusMd, other.radiusMd, t),
      radiusLg: _lerp(radiusLg, other.radiusLg, t),
      radiusXl: _lerp(radiusXl, other.radiusXl, t),
      radiusFull: _lerp(radiusFull, other.radiusFull, t),
    );
  }

  double _lerp(double a, double b, double t) => a + (b - a) * t;
}
