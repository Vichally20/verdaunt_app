import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Colour roles the screens paint with, resolved per brightness.
///
/// Role names follow [AppColors] so light mode is unchanged. In dark mode
/// `graphite` is the call-to-action fill (light mineral), and the fixed
/// income and expense tones are lifted so they read on `#121412`.
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surfaceContainerLowest,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.outline,
    required this.outlineVariant,
    required this.graphite,
    required this.onPrimary,
    required this.onPrimaryContainer,
    required this.income,
    required this.incomeFill,
    required this.expense,
    required this.expenseFill,
    required this.tertiaryFixed,
    required this.onTertiaryFixedVariant,
    required this.inputFocus,
    required this.dock,
    required this.dockSelected,
    required this.onDockSelected,
    required this.onDock,
    required this.shadow,
  });

  final Color background;

  /// Card and field fill.
  final Color surfaceContainerLowest;

  /// Pebbles, neutral chips, avatars.
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color outline;
  final Color outlineVariant;

  /// Call-to-action and inverse card fill.
  final Color graphite;

  /// Text and icons on [graphite].
  final Color onPrimary;

  /// Quiet text on [graphite].
  final Color onPrimaryContainer;
  final Color income;
  final Color incomeFill;
  final Color expense;
  final Color expenseFill;

  /// Warning chip fill and ink.
  final Color tertiaryFixed;
  final Color onTertiaryFixedVariant;
  final Color inputFocus;

  /// Floating tab bar.
  final Color dock;
  final Color dockSelected;
  final Color onDockSelected;
  final Color onDock;

  /// Ambient card shadow tint.
  final Color shadow;

  static const light = AppPalette(
    background: AppColors.background,
    surfaceContainerLowest: AppColors.surfaceContainerLowest,
    surfaceContainer: AppColors.surfaceContainer,
    surfaceContainerHigh: AppColors.surfaceContainerHigh,
    onSurface: AppColors.onSurface,
    onSurfaceVariant: AppColors.onSurfaceVariant,
    outline: AppColors.outline,
    outlineVariant: AppColors.outlineVariant,
    graphite: AppColors.graphite,
    onPrimary: AppColors.onPrimary,
    onPrimaryContainer: AppColors.onPrimaryContainer,
    income: AppColors.income,
    incomeFill: Color(0x1A2E7D52),
    expense: AppColors.expense,
    expenseFill: Color(0x149E3B3B),
    tertiaryFixed: AppColors.tertiaryFixed,
    onTertiaryFixedVariant: AppColors.onTertiaryFixedVariant,
    inputFocus: AppColors.inputFocus,
    dock: AppColors.graphite,
    dockSelected: AppColors.surfaceContainerLowest,
    onDockSelected: AppColors.onSurface,
    onDock: AppColors.onPrimaryContainer,
    shadow: Color(0x0D2C2D30),
  );

  static const dark = AppPalette(
    background: AppDarkColors.background,
    surfaceContainerLowest: Color(0xFF1C1E1C),
    surfaceContainer: Color(0xFF292B29),
    surfaceContainerHigh: AppDarkColors.surfaceContainerHighest,
    onSurface: AppDarkColors.onSurface,
    onSurfaceVariant: AppDarkColors.onSurfaceVariant,
    outline: AppDarkColors.outline,
    outlineVariant: AppDarkColors.outlineVariant,
    graphite: AppDarkColors.cta,
    onPrimary: AppDarkColors.onCta,
    onPrimaryContainer: AppDarkColors.inversePrimary,
    income: Color(0xFF6CC495),
    incomeFill: Color(0x266CC495),
    expense: Color(0xFFE39A9A),
    expenseFill: Color(0x26E39A9A),
    tertiaryFixed: Color(0xFF38352B),
    onTertiaryFixedVariant: AppDarkColors.tertiaryFixed,
    inputFocus: AppDarkColors.inputFocus,
    dock: Color(0xFF262826),
    dockSelected: AppDarkColors.cta,
    onDockSelected: AppDarkColors.onCta,
    onDock: AppDarkColors.outline,
    shadow: Color(0x40000000),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? surfaceContainerLowest,
    Color? surfaceContainer,
    Color? surfaceContainerHigh,
    Color? onSurface,
    Color? onSurfaceVariant,
    Color? outline,
    Color? outlineVariant,
    Color? graphite,
    Color? onPrimary,
    Color? onPrimaryContainer,
    Color? income,
    Color? incomeFill,
    Color? expense,
    Color? expenseFill,
    Color? tertiaryFixed,
    Color? onTertiaryFixedVariant,
    Color? inputFocus,
    Color? dock,
    Color? dockSelected,
    Color? onDockSelected,
    Color? onDock,
    Color? shadow,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surfaceContainerLowest:
          surfaceContainerLowest ?? this.surfaceContainerLowest,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      surfaceContainerHigh: surfaceContainerHigh ?? this.surfaceContainerHigh,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceVariant: onSurfaceVariant ?? this.onSurfaceVariant,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
      graphite: graphite ?? this.graphite,
      onPrimary: onPrimary ?? this.onPrimary,
      onPrimaryContainer: onPrimaryContainer ?? this.onPrimaryContainer,
      income: income ?? this.income,
      incomeFill: incomeFill ?? this.incomeFill,
      expense: expense ?? this.expense,
      expenseFill: expenseFill ?? this.expenseFill,
      tertiaryFixed: tertiaryFixed ?? this.tertiaryFixed,
      onTertiaryFixedVariant:
          onTertiaryFixedVariant ?? this.onTertiaryFixedVariant,
      inputFocus: inputFocus ?? this.inputFocus,
      dock: dock ?? this.dock,
      dockSelected: dockSelected ?? this.dockSelected,
      onDockSelected: onDockSelected ?? this.onDockSelected,
      onDock: onDock ?? this.onDock,
      shadow: shadow ?? this.shadow,
    );
  }

  @override
  AppPalette lerp(covariant ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      background: l(background, other.background),
      surfaceContainerLowest: l(
        surfaceContainerLowest,
        other.surfaceContainerLowest,
      ),
      surfaceContainer: l(surfaceContainer, other.surfaceContainer),
      surfaceContainerHigh: l(surfaceContainerHigh, other.surfaceContainerHigh),
      onSurface: l(onSurface, other.onSurface),
      onSurfaceVariant: l(onSurfaceVariant, other.onSurfaceVariant),
      outline: l(outline, other.outline),
      outlineVariant: l(outlineVariant, other.outlineVariant),
      graphite: l(graphite, other.graphite),
      onPrimary: l(onPrimary, other.onPrimary),
      onPrimaryContainer: l(onPrimaryContainer, other.onPrimaryContainer),
      income: l(income, other.income),
      incomeFill: l(incomeFill, other.incomeFill),
      expense: l(expense, other.expense),
      expenseFill: l(expenseFill, other.expenseFill),
      tertiaryFixed: l(tertiaryFixed, other.tertiaryFixed),
      onTertiaryFixedVariant: l(
        onTertiaryFixedVariant,
        other.onTertiaryFixedVariant,
      ),
      inputFocus: l(inputFocus, other.inputFocus),
      dock: l(dock, other.dock),
      dockSelected: l(dockSelected, other.dockSelected),
      onDockSelected: l(onDockSelected, other.onDockSelected),
      onDock: l(onDock, other.onDock),
      shadow: l(shadow, other.shadow),
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}
