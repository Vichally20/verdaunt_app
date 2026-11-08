import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_palette.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

export 'app_colors.dart';
export 'app_palette.dart';
export 'app_spacing.dart';
export 'app_typography.dart';

/// Light and dark [ThemeData] for Luminous Alabaster Wealth.
abstract final class AppTheme {
  static ThemeData get light {
    return _theme(
      brightness: Brightness.light,
      colors: AppColorExtension.light,
      text: AppTextExtension.light,
      scheme: _lightScheme,
      overlay: SystemUiOverlayStyle.dark,
    );
  }

  static ThemeData get dark {
    return _theme(
      brightness: Brightness.dark,
      colors: AppColorExtension.dark,
      text: AppTextExtension.dark,
      scheme: _darkScheme,
      overlay: SystemUiOverlayStyle.light,
    );
  }

  static const ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    primaryContainer: AppColors.primaryContainer,
    onPrimaryContainer: AppColors.onPrimaryContainer,
    primaryFixed: AppColors.primaryFixed,
    primaryFixedDim: AppColors.primaryFixedDim,
    onPrimaryFixed: AppColors.onPrimaryFixed,
    onPrimaryFixedVariant: AppColors.onPrimaryFixedVariant,
    secondary: AppColors.secondary,
    onSecondary: AppColors.onSecondary,
    secondaryContainer: AppColors.secondaryContainer,
    onSecondaryContainer: AppColors.onSecondaryContainer,
    secondaryFixed: AppColors.secondaryFixed,
    secondaryFixedDim: AppColors.secondaryFixedDim,
    onSecondaryFixed: AppColors.onSecondaryFixed,
    onSecondaryFixedVariant: AppColors.onSecondaryFixedVariant,
    tertiary: AppColors.tertiary,
    onTertiary: AppColors.onTertiary,
    tertiaryContainer: AppColors.tertiaryContainer,
    onTertiaryContainer: AppColors.onTertiaryContainer,
    tertiaryFixed: AppColors.tertiaryFixed,
    tertiaryFixedDim: AppColors.tertiaryFixedDim,
    onTertiaryFixed: AppColors.onTertiaryFixed,
    onTertiaryFixedVariant: AppColors.onTertiaryFixedVariant,
    error: AppColors.error,
    onError: AppColors.onError,
    errorContainer: AppColors.errorContainer,
    onErrorContainer: AppColors.onErrorContainer,
    surface: AppColors.surface,
    onSurface: AppColors.onSurface,
    surfaceDim: AppColors.surfaceDim,
    surfaceBright: AppColors.surfaceBright,
    surfaceContainerLowest: AppColors.surfaceContainerLowest,
    surfaceContainerLow: AppColors.surfaceContainerLow,
    surfaceContainer: AppColors.surfaceContainer,
    surfaceContainerHigh: AppColors.surfaceContainerHigh,
    surfaceContainerHighest: AppColors.surfaceContainerHighest,
    onSurfaceVariant: AppColors.onSurfaceVariant,
    outline: AppColors.outline,
    outlineVariant: AppColors.outlineVariant,
    inverseSurface: AppColors.inverseSurface,
    onInverseSurface: AppColors.inverseOnSurface,
    inversePrimary: AppColors.inversePrimary,
    surfaceTint: AppColors.surfaceTint,
    shadow: AppColors.level3Shadow,
  );

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppDarkColors.primary,
    onPrimary: AppDarkColors.onPrimary,
    primaryContainer: AppDarkColors.primaryContainer,
    onPrimaryContainer: AppDarkColors.onPrimaryContainer,
    primaryFixed: AppDarkColors.primaryFixed,
    primaryFixedDim: AppDarkColors.primaryFixedDim,
    onPrimaryFixed: AppDarkColors.onPrimaryFixed,
    onPrimaryFixedVariant: AppDarkColors.onPrimaryFixedVariant,
    secondary: AppDarkColors.secondary,
    onSecondary: AppDarkColors.onSecondary,
    secondaryContainer: AppDarkColors.secondaryContainer,
    onSecondaryContainer: AppDarkColors.onSecondaryContainer,
    secondaryFixed: AppDarkColors.secondaryFixed,
    secondaryFixedDim: AppDarkColors.secondaryFixedDim,
    onSecondaryFixed: AppDarkColors.onSecondaryFixed,
    onSecondaryFixedVariant: AppDarkColors.onSecondaryFixedVariant,
    tertiary: AppDarkColors.tertiary,
    onTertiary: AppDarkColors.onTertiary,
    tertiaryContainer: AppDarkColors.tertiaryContainer,
    onTertiaryContainer: AppDarkColors.onTertiaryContainer,
    tertiaryFixed: AppDarkColors.tertiaryFixed,
    tertiaryFixedDim: AppDarkColors.tertiaryFixedDim,
    onTertiaryFixed: AppDarkColors.onTertiaryFixed,
    onTertiaryFixedVariant: AppDarkColors.onTertiaryFixedVariant,
    error: AppDarkColors.error,
    onError: AppDarkColors.onError,
    errorContainer: AppDarkColors.errorContainer,
    onErrorContainer: AppDarkColors.onErrorContainer,
    surface: AppDarkColors.surface,
    onSurface: AppDarkColors.onSurface,
    surfaceDim: AppDarkColors.surfaceDim,
    surfaceBright: AppDarkColors.surfaceBright,
    surfaceContainerLowest: AppDarkColors.surfaceContainerLowest,
    surfaceContainerLow: AppDarkColors.surfaceContainerLow,
    surfaceContainer: AppDarkColors.surfaceContainer,
    surfaceContainerHigh: AppDarkColors.surfaceContainerHigh,
    surfaceContainerHighest: AppDarkColors.surfaceContainerHighest,
    onSurfaceVariant: AppDarkColors.onSurfaceVariant,
    outline: AppDarkColors.outline,
    outlineVariant: AppDarkColors.outlineVariant,
    inverseSurface: AppDarkColors.inverseSurface,
    onInverseSurface: AppDarkColors.inverseOnSurface,
    inversePrimary: AppDarkColors.inversePrimary,
    surfaceTint: AppDarkColors.surfaceTint,
    shadow: AppDarkColors.level3Shadow,
  );

  static ThemeData _theme({
    required Brightness brightness,
    required AppColorExtension colors,
    required AppTextExtension text,
    required ColorScheme scheme,
    required SystemUiOverlayStyle overlay,
  }) {
    final pill = RoundedRectangleBorder(borderRadius: AppRadius.borderFull);
    final cardShape = RoundedRectangleBorder(
      borderRadius: AppRadius.borderLg,
      side: BorderSide(color: colors.level1Border),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      fontFamily: AppTypography.fontFamily,
      splashFactory: InkRipple.splashFactory,
      textTheme: _textTheme(text),
      iconTheme: IconThemeData(color: scheme.onSurfaceVariant, size: 20),
      dividerColor: scheme.outlineVariant,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: overlay,
        titleTextStyle: text.headlineSm,
      ),
      cardTheme: CardThemeData(
        color: colors.level1Fill,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: cardShape,
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.level3Fill,
        elevation: 0,
        shape: cardShape,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.level3Fill,
        modalBackgroundColor: colors.level3Fill,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.lg),
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.cta,
          foregroundColor: colors.onCta,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.buttonPaddingX,
            vertical: AppSpacing.buttonPaddingY,
          ),
          shape: pill,
          textStyle: AppTypography.labelLg.copyWith(color: colors.onCta),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.cta,
          foregroundColor: colors.onCta,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.buttonPaddingX,
            vertical: AppSpacing.buttonPaddingY,
          ),
          shape: pill,
          textStyle: AppTypography.labelLg.copyWith(color: colors.onCta),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: colors.secondaryGlassFill,
          foregroundColor: scheme.onSurface,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.buttonPaddingX,
            vertical: AppSpacing.buttonPaddingY,
          ),
          side: BorderSide(color: colors.secondaryGlassBorder),
          shape: pill,
          textStyle: AppTypography.labelLg.copyWith(color: scheme.onSurface),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.onSurface,
          textStyle: AppTypography.labelLg,
          shape: pill,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: scheme.onSurface,
          backgroundColor: colors.level1Fill,
          fixedSize: const Size(AppSpacing.iconButton, AppSpacing.iconButton),
          shape: CircleBorder(side: BorderSide(color: colors.level1Border)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.inputFill,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.margin,
          vertical: AppSpacing.md,
        ),
        hintStyle: text.bodyLg.copyWith(color: scheme.outline),
        border: _fieldBorder(colors.glassBorder),
        enabledBorder: _fieldBorder(colors.glassBorder),
        focusedBorder: _fieldBorder(colors.inputFocus),
        errorBorder: _fieldBorder(scheme.error),
        focusedErrorBorder: _fieldBorder(scheme.error),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colors.secondaryGlassFill,
        labelStyle: text.labelMd,
        side: BorderSide(color: colors.secondaryGlassBorder),
        shape: pill,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: const WidgetStatePropertyAll(Colors.white),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return colors.cta;
          return colors.switchTrack;
        }),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: scheme.primary,
        selectionColor: scheme.primary.withValues(alpha: 0.24),
        selectionHandleColor: scheme.primary,
      ),
      extensions: [
        colors,
        text,
        AppSpacingExtension.standard,
        brightness == Brightness.dark ? AppPalette.dark : AppPalette.light,
      ],
    );
  }

  static TextTheme _textTheme(AppTextExtension text) {
    return TextTheme(
      displayLarge: text.displayLg,
      displayMedium: text.headlineLg,
      displaySmall: text.headlineLgMobile,
      headlineLarge: text.headlineLg,
      headlineMedium: text.headlineMd,
      headlineSmall: text.headlineSm,
      titleLarge: text.headlineMd,
      titleMedium: text.headlineSm,
      titleSmall: text.labelLg,
      bodyLarge: text.bodyLg,
      bodyMedium: text.bodyMd,
      bodySmall: text.bodySm,
      labelLarge: text.labelLg,
      labelMedium: text.labelMd,
      labelSmall: text.labelSm,
    );
  }

  static OutlineInputBorder _fieldBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: AppRadius.borderFull,
      borderSide: BorderSide(color: color),
    );
  }
}

/// Blur distances and the spec's ambient shadows.
abstract final class AppElevation {
  static const double level1Blur = 20;
  static const double level2Blur = 28;

  static List<BoxShadow> level1(Color shadow) {
    return [
      BoxShadow(
        color: shadow,
        offset: const Offset(0, 8),
        blurRadius: 24,
        spreadRadius: -4,
      ),
    ];
  }

  static List<BoxShadow> level2(Color shadow, Color soft) {
    return [
      BoxShadow(
        color: shadow,
        offset: const Offset(0, 16),
        blurRadius: 36,
        spreadRadius: -6,
      ),
      BoxShadow(color: soft, offset: const Offset(0, 2), blurRadius: 6),
    ];
  }

  static List<BoxShadow> level3(Color shadow) {
    return [
      BoxShadow(
        color: shadow,
        offset: const Offset(0, 24),
        blurRadius: 48,
        spreadRadius: -8,
      ),
    ];
  }
}

/// Frosted surfaces. Wrap with [BackdropFilter] using [AppElevation] blur
/// when the fill should actually blur what sits behind it.
abstract final class AppSurfaces {
  static BoxDecoration level1(AppColorExtension colors) {
    return BoxDecoration(
      color: colors.level1Fill,
      borderRadius: AppRadius.borderLg,
      border: Border.all(color: colors.level1Border),
      boxShadow: AppElevation.level1(colors.level1Shadow),
    );
  }

  static BoxDecoration level2(AppColorExtension colors) {
    return BoxDecoration(
      color: colors.level2Fill,
      borderRadius: AppRadius.borderLg,
      border: Border.all(color: colors.level2Border),
      boxShadow: AppElevation.level2(
        colors.level2Shadow,
        colors.level2ShadowSoft,
      ),
    );
  }

  static BoxDecoration level3(AppColorExtension colors) {
    return BoxDecoration(
      color: colors.level3Fill,
      borderRadius: AppRadius.borderXl,
      boxShadow: AppElevation.level3(colors.level3Shadow),
    );
  }

  /// Specular wash from top-left to bottom-right.
  static LinearGradient sheen(AppColorExtension colors) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [colors.sheenStart, colors.sheenEnd],
    );
  }
}

/// Shortcuts for the Luminous Alabaster theme extensions.
extension AppThemeContext on BuildContext {
  AppColorExtension get colors {
    return Theme.of(this).extension<AppColorExtension>() ??
        AppColorExtension.light;
  }

  AppTextExtension get typography {
    return Theme.of(this).extension<AppTextExtension>() ??
        AppTextExtension.light;
  }

  AppSpacingExtension get spacing {
    return Theme.of(this).extension<AppSpacingExtension>() ??
        AppSpacingExtension.standard;
  }

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}
