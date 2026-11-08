import 'package:flutter/material.dart';

/// Light palette for Luminous Alabaster Wealth.
///
/// Material roles come from the color tokens. Glass, income, and expense
/// come from the brand specification.
abstract final class AppColors {
  // Material surface roles
  static const Color surface = Color(0xFFFAF9F6);
  static const Color surfaceDim = Color(0xFFDBDAD7);
  static const Color surfaceBright = Color(0xFFFAF9F6);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF4F3F0);
  static const Color surfaceContainer = Color(0xFFEFEEEB);
  static const Color surfaceContainerHigh = Color(0xFFE9E8E5);
  static const Color surfaceContainerHighest = Color(0xFFE3E2DF);
  static const Color onSurface = Color(0xFF1B1C1A);
  static const Color onSurfaceVariant = Color(0xFF45474A);
  static const Color inverseSurface = Color(0xFF2F312F);
  static const Color inverseOnSurface = Color(0xFFF2F1EE);
  static const Color outline = Color(0xFF76777B);
  static const Color outlineVariant = Color(0xFFC6C6CA);
  static const Color surfaceTint = Color(0xFF5E5E61);
  static const Color surfaceVariant = Color(0xFFE3E2DF);

  // Primary roles
  static const Color primary = Color(0xFF17191B);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFF2C2D30);
  static const Color onPrimaryContainer = Color(0xFF949498);
  static const Color inversePrimary = Color(0xFFC7C6CA);

  // Secondary roles
  static const Color secondary = Color(0xFF605E5A);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFE6E2DC);
  static const Color onSecondaryContainer = Color(0xFF66645F);

  // Tertiary roles
  static const Color tertiary = Color(0xFF1B190F);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFF302D22);
  static const Color onTertiaryContainer = Color(0xFF999486);

  // Error roles
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  // Fixed roles (shared with dark)
  static const Color primaryFixed = Color(0xFFE3E2E6);
  static const Color primaryFixedDim = Color(0xFFC7C6CA);
  static const Color onPrimaryFixed = Color(0xFF1A1C1E);
  static const Color onPrimaryFixedVariant = Color(0xFF46474A);
  static const Color secondaryFixed = Color(0xFFE6E2DC);
  static const Color secondaryFixedDim = Color(0xFFCAC6C0);
  static const Color onSecondaryFixed = Color(0xFF1C1C18);
  static const Color onSecondaryFixedVariant = Color(0xFF484742);
  static const Color tertiaryFixed = Color(0xFFE8E2D2);
  static const Color tertiaryFixedDim = Color(0xFFCCC6B6);
  static const Color onTertiaryFixed = Color(0xFF1E1C12);
  static const Color onTertiaryFixedVariant = Color(0xFF4A473B);

  // Background roles
  static const Color background = Color(0xFFFAF9F6);
  static const Color onBackground = Color(0xFF1B1C1A);

  /// Deep graphite used for primary pill buttons (`#2C2D30`).
  static const Color graphite = Color(0xFF2C2D30);

  /// Soft champagne silver (`#E6E2DC`).
  static const Color champagne = Color(0xFFE6E2DC);

  /// Warm alabaster highlight (`#D4CEBE`).
  static const Color alabaster = Color(0xFFD4CEBE);

  /// Airy canvas (`#F4F3F0`).
  static const Color canvas = Color(0xFFF4F3F0);

  /// Inbound transfers and positive growth (`#2E7D52`).
  static const Color income = Color(0xFF2E7D52);
  static const Color onIncome = Color(0xFFFFFFFF);

  /// Debits and transactional outflows (`#9E3B3B`).
  static const Color expense = Color(0xFF9E3B3B);
  static const Color onExpense = Color(0xFFFFFFFF);

  /// Primary figures at 60% opacity, so decimals can sit quieter.
  static const Color figureMuted = Color(0x991B1C1A);

  /// Filled call-to-action. Light mode uses graphite.
  static const Color cta = graphite;
  static const Color onCta = Color(0xFFFFFFFF);

  // Glass — light
  static const Color surfaceTranslucent = Color(0xA6FFFFFF);
  static const Color glassBorder = Color(0xD9FFFFFF);
  static const Color level1Fill = Color(0x8CFFFFFF);
  static const Color level1Border = Color(0xCCFFFFFF);
  static const Color level1Shadow = Color(0x0A2C2D30);
  static const Color level2Fill = Color(0xBFFFFFFF);
  static const Color level2Border = Color(0xF2FFFFFF);
  static const Color level2Shadow = Color(0x0F2C2D30);
  static const Color level2ShadowSoft = Color(0x05000000);
  static const Color level3Fill = Color(0xD9FFFFFF);
  static const Color level3Shadow = Color(0x1F2C2D30);
  static const Color sheenStart = Color(0x66FFFFFF);
  static const Color sheenEnd = Color(0x00FFFFFF);
  static const Color inputFill = Color(0x99FFFFFF);
  static const Color inputFocus = Color(0x4D2C2D30);
  static const Color switchTrack = Color(0x0A000000);
  static const Color secondaryGlassFill = Color(0xCCFFFFFF);
  static const Color secondaryGlassBorder = Color(0xE6FFFFFF);

  // Names still used by existing screens, resolved onto this palette.
  static const Color surfaceAlt = surfaceContainer;
  static const Color accent = primary;
  static const Color accentPressed = primaryContainer;
  static const Color emerald = income;
  static const Color warning = onTertiaryFixed;
  static const Color danger = expense;
  static const Color unread = expense;
  static const Color textPrimary = onSurface;
  static const Color textBody = onSurface;
  static const Color textSecondary = onSurfaceVariant;
  static const Color textMuted = outline;
  static const Color textOnAccent = onPrimary;
  static const Color border = outlineVariant;
  static const Color accentFill = Color(0x1F17191B);
  static const Color accentBorder = Color(0x4017191B);
  static const Color warningFill = tertiaryFixed;
  static const Color warningBorder = tertiaryFixedDim;
  static const Color warningSurface = tertiaryFixed;
  static const Color dangerFill = errorContainer;
  static const Color dangerBorder = Color(0x409E3B3B);
  static const Color whatsapp = AppChannelColors.whatsapp;
  static const Color instagramAmber = AppChannelColors.instagramAmber;
  static const Color instagramRose = AppChannelColors.instagramRose;
  static const Color instagramViolet = AppChannelColors.instagramViolet;
}

/// Dark palette for Luminous Alabaster Wealth.
///
/// Glass alphas are lowered so light type stays readable on `#121412`.
/// The dark write-up repeated the light glass values, which would paint
/// near-white cards under light text.
abstract final class AppDarkColors {
  static const Color surface = Color(0xFF121412);
  static const Color surfaceDim = Color(0xFF121412);
  static const Color surfaceBright = Color(0xFF383938);
  static const Color surfaceContainerLowest = Color(0xFF0D0F0D);
  static const Color surfaceContainerLow = Color(0xFF1B1C1A);
  static const Color surfaceContainer = Color(0xFF1F201E);
  static const Color surfaceContainerHigh = Color(0xFF292A29);
  static const Color surfaceContainerHighest = Color(0xFF343533);
  static const Color onSurface = Color(0xFFE3E2DF);
  static const Color onSurfaceVariant = Color(0xFFC6C6CA);
  static const Color inverseSurface = Color(0xFFE3E2DF);
  static const Color inverseOnSurface = Color(0xFF2F312F);
  static const Color outline = Color(0xFF909095);
  static const Color outlineVariant = Color(0xFF45474A);
  static const Color surfaceTint = Color(0xFFC7C6CA);
  static const Color surfaceVariant = Color(0xFF343533);

  static const Color primary = Color(0xFFC7C6CA);
  static const Color onPrimary = Color(0xFF2F3033);
  static const Color primaryContainer = Color(0xFF2C2D30);
  static const Color onPrimaryContainer = Color(0xFF949498);
  static const Color inversePrimary = Color(0xFF5E5E61);

  static const Color secondary = Color(0xFFCAC6C0);
  static const Color onSecondary = Color(0xFF31302C);
  static const Color secondaryContainer = Color(0xFF484742);
  static const Color onSecondaryContainer = Color(0xFFB8B5AF);

  static const Color tertiary = Color(0xFFCCC6B6);
  static const Color onTertiary = Color(0xFF333025);
  static const Color tertiaryContainer = Color(0xFF302D22);
  static const Color onTertiaryContainer = Color(0xFF999486);

  static const Color error = Color(0xFFFFB4AB);
  static const Color onError = Color(0xFF690005);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color onErrorContainer = Color(0xFFFFDAD6);

  static const Color primaryFixed = AppColors.primaryFixed;
  static const Color primaryFixedDim = AppColors.primaryFixedDim;
  static const Color onPrimaryFixed = AppColors.onPrimaryFixed;
  static const Color onPrimaryFixedVariant = AppColors.onPrimaryFixedVariant;
  static const Color secondaryFixed = AppColors.secondaryFixed;
  static const Color secondaryFixedDim = AppColors.secondaryFixedDim;
  static const Color onSecondaryFixed = AppColors.onSecondaryFixed;
  static const Color onSecondaryFixedVariant =
      AppColors.onSecondaryFixedVariant;
  static const Color tertiaryFixed = AppColors.tertiaryFixed;
  static const Color tertiaryFixedDim = AppColors.tertiaryFixedDim;
  static const Color onTertiaryFixed = AppColors.onTertiaryFixed;
  static const Color onTertiaryFixedVariant = AppColors.onTertiaryFixedVariant;

  static const Color background = Color(0xFF121412);
  static const Color onBackground = Color(0xFFE3E2DF);

  static const Color graphite = AppColors.graphite;
  static const Color champagne = AppColors.champagne;
  static const Color alabaster = AppColors.alabaster;
  static const Color canvas = background;
  static const Color income = AppColors.income;
  static const Color onIncome = AppColors.onIncome;
  static const Color expense = AppColors.expense;
  static const Color onExpense = AppColors.onExpense;
  static const Color figureMuted = Color(0x99E3E2DF);

  /// Dark call-to-action uses the light mineral primary, not graphite on graphite.
  static const Color cta = primary;
  static const Color onCta = onPrimary;

  static const Color surfaceTranslucent = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x2EFFFFFF);
  static const Color level1Fill = Color(0x0FFFFFFF);
  static const Color level1Border = Color(0x24FFFFFF);
  static const Color level1Shadow = Color(0x59000000);
  static const Color level2Fill = Color(0x1AFFFFFF);
  static const Color level2Border = Color(0x38FFFFFF);
  static const Color level2Shadow = Color(0x73000000);
  static const Color level2ShadowSoft = Color(0x33000000);
  static const Color level3Fill = Color(0xEB2C2D30);
  static const Color level3Shadow = Color(0x8C000000);
  static const Color sheenStart = Color(0x29FFFFFF);
  static const Color sheenEnd = Color(0x00FFFFFF);
  static const Color inputFill = Color(0x14FFFFFF);
  static const Color inputFocus = Color(0x8CC7C6CA);
  static const Color switchTrack = Color(0x14FFFFFF);
  static const Color secondaryGlassFill = Color(0x1AFFFFFF);
  static const Color secondaryGlassBorder = Color(0x2EFFFFFF);
}

/// External channel marks. These are not Luminous Alabaster chrome.
abstract final class AppChannelColors {
  static const Color whatsapp = Color(0xFF25D366);
  static const Color instagramAmber = Color(0xFFF59E0B);
  static const Color instagramRose = Color(0xFFF43F5E);
  static const Color instagramViolet = Color(0xFF9333EA);
}

/// Semantic and glass colors beyond [ColorScheme].
class AppColorExtension extends ThemeExtension<AppColorExtension> {
  final Color primaryFixed;
  final Color primaryFixedDim;
  final Color onPrimaryFixed;
  final Color onPrimaryFixedVariant;
  final Color secondaryFixed;
  final Color secondaryFixedDim;
  final Color onSecondaryFixed;
  final Color onSecondaryFixedVariant;
  final Color tertiaryFixed;
  final Color tertiaryFixedDim;
  final Color onTertiaryFixed;
  final Color onTertiaryFixedVariant;
  final Color income;
  final Color onIncome;
  final Color expense;
  final Color onExpense;
  final Color figureMuted;
  final Color graphite;
  final Color champagne;
  final Color alabaster;
  final Color canvas;
  final Color cta;
  final Color onCta;
  final Color surfaceTranslucent;
  final Color glassBorder;
  final Color level1Fill;
  final Color level1Border;
  final Color level1Shadow;
  final Color level2Fill;
  final Color level2Border;
  final Color level2Shadow;
  final Color level2ShadowSoft;
  final Color level3Fill;
  final Color level3Shadow;
  final Color sheenStart;
  final Color sheenEnd;
  final Color inputFill;
  final Color inputFocus;
  final Color switchTrack;
  final Color secondaryGlassFill;
  final Color secondaryGlassBorder;

  const AppColorExtension({
    required this.primaryFixed,
    required this.primaryFixedDim,
    required this.onPrimaryFixed,
    required this.onPrimaryFixedVariant,
    required this.secondaryFixed,
    required this.secondaryFixedDim,
    required this.onSecondaryFixed,
    required this.onSecondaryFixedVariant,
    required this.tertiaryFixed,
    required this.tertiaryFixedDim,
    required this.onTertiaryFixed,
    required this.onTertiaryFixedVariant,
    required this.income,
    required this.onIncome,
    required this.expense,
    required this.onExpense,
    required this.figureMuted,
    required this.graphite,
    required this.champagne,
    required this.alabaster,
    required this.canvas,
    required this.cta,
    required this.onCta,
    required this.surfaceTranslucent,
    required this.glassBorder,
    required this.level1Fill,
    required this.level1Border,
    required this.level1Shadow,
    required this.level2Fill,
    required this.level2Border,
    required this.level2Shadow,
    required this.level2ShadowSoft,
    required this.level3Fill,
    required this.level3Shadow,
    required this.sheenStart,
    required this.sheenEnd,
    required this.inputFill,
    required this.inputFocus,
    required this.switchTrack,
    required this.secondaryGlassFill,
    required this.secondaryGlassBorder,
  });

  static const AppColorExtension light = AppColorExtension(
    primaryFixed: AppColors.primaryFixed,
    primaryFixedDim: AppColors.primaryFixedDim,
    onPrimaryFixed: AppColors.onPrimaryFixed,
    onPrimaryFixedVariant: AppColors.onPrimaryFixedVariant,
    secondaryFixed: AppColors.secondaryFixed,
    secondaryFixedDim: AppColors.secondaryFixedDim,
    onSecondaryFixed: AppColors.onSecondaryFixed,
    onSecondaryFixedVariant: AppColors.onSecondaryFixedVariant,
    tertiaryFixed: AppColors.tertiaryFixed,
    tertiaryFixedDim: AppColors.tertiaryFixedDim,
    onTertiaryFixed: AppColors.onTertiaryFixed,
    onTertiaryFixedVariant: AppColors.onTertiaryFixedVariant,
    income: AppColors.income,
    onIncome: AppColors.onIncome,
    expense: AppColors.expense,
    onExpense: AppColors.onExpense,
    figureMuted: AppColors.figureMuted,
    graphite: AppColors.graphite,
    champagne: AppColors.champagne,
    alabaster: AppColors.alabaster,
    canvas: AppColors.canvas,
    cta: AppColors.cta,
    onCta: AppColors.onCta,
    surfaceTranslucent: AppColors.surfaceTranslucent,
    glassBorder: AppColors.glassBorder,
    level1Fill: AppColors.level1Fill,
    level1Border: AppColors.level1Border,
    level1Shadow: AppColors.level1Shadow,
    level2Fill: AppColors.level2Fill,
    level2Border: AppColors.level2Border,
    level2Shadow: AppColors.level2Shadow,
    level2ShadowSoft: AppColors.level2ShadowSoft,
    level3Fill: AppColors.level3Fill,
    level3Shadow: AppColors.level3Shadow,
    sheenStart: AppColors.sheenStart,
    sheenEnd: AppColors.sheenEnd,
    inputFill: AppColors.inputFill,
    inputFocus: AppColors.inputFocus,
    switchTrack: AppColors.switchTrack,
    secondaryGlassFill: AppColors.secondaryGlassFill,
    secondaryGlassBorder: AppColors.secondaryGlassBorder,
  );

  static const AppColorExtension dark = AppColorExtension(
    primaryFixed: AppDarkColors.primaryFixed,
    primaryFixedDim: AppDarkColors.primaryFixedDim,
    onPrimaryFixed: AppDarkColors.onPrimaryFixed,
    onPrimaryFixedVariant: AppDarkColors.onPrimaryFixedVariant,
    secondaryFixed: AppDarkColors.secondaryFixed,
    secondaryFixedDim: AppDarkColors.secondaryFixedDim,
    onSecondaryFixed: AppDarkColors.onSecondaryFixed,
    onSecondaryFixedVariant: AppDarkColors.onSecondaryFixedVariant,
    tertiaryFixed: AppDarkColors.tertiaryFixed,
    tertiaryFixedDim: AppDarkColors.tertiaryFixedDim,
    onTertiaryFixed: AppDarkColors.onTertiaryFixed,
    onTertiaryFixedVariant: AppDarkColors.onTertiaryFixedVariant,
    income: AppDarkColors.income,
    onIncome: AppDarkColors.onIncome,
    expense: AppDarkColors.expense,
    onExpense: AppDarkColors.onExpense,
    figureMuted: AppDarkColors.figureMuted,
    graphite: AppDarkColors.graphite,
    champagne: AppDarkColors.champagne,
    alabaster: AppDarkColors.alabaster,
    canvas: AppDarkColors.canvas,
    cta: AppDarkColors.cta,
    onCta: AppDarkColors.onCta,
    surfaceTranslucent: AppDarkColors.surfaceTranslucent,
    glassBorder: AppDarkColors.glassBorder,
    level1Fill: AppDarkColors.level1Fill,
    level1Border: AppDarkColors.level1Border,
    level1Shadow: AppDarkColors.level1Shadow,
    level2Fill: AppDarkColors.level2Fill,
    level2Border: AppDarkColors.level2Border,
    level2Shadow: AppDarkColors.level2Shadow,
    level2ShadowSoft: AppDarkColors.level2ShadowSoft,
    level3Fill: AppDarkColors.level3Fill,
    level3Shadow: AppDarkColors.level3Shadow,
    sheenStart: AppDarkColors.sheenStart,
    sheenEnd: AppDarkColors.sheenEnd,
    inputFill: AppDarkColors.inputFill,
    inputFocus: AppDarkColors.inputFocus,
    switchTrack: AppDarkColors.switchTrack,
    secondaryGlassFill: AppDarkColors.secondaryGlassFill,
    secondaryGlassBorder: AppDarkColors.secondaryGlassBorder,
  );

  @override
  ThemeExtension<AppColorExtension> copyWith({
    Color? primaryFixed,
    Color? primaryFixedDim,
    Color? onPrimaryFixed,
    Color? onPrimaryFixedVariant,
    Color? secondaryFixed,
    Color? secondaryFixedDim,
    Color? onSecondaryFixed,
    Color? onSecondaryFixedVariant,
    Color? tertiaryFixed,
    Color? tertiaryFixedDim,
    Color? onTertiaryFixed,
    Color? onTertiaryFixedVariant,
    Color? income,
    Color? onIncome,
    Color? expense,
    Color? onExpense,
    Color? figureMuted,
    Color? graphite,
    Color? champagne,
    Color? alabaster,
    Color? canvas,
    Color? cta,
    Color? onCta,
    Color? surfaceTranslucent,
    Color? glassBorder,
    Color? level1Fill,
    Color? level1Border,
    Color? level1Shadow,
    Color? level2Fill,
    Color? level2Border,
    Color? level2Shadow,
    Color? level2ShadowSoft,
    Color? level3Fill,
    Color? level3Shadow,
    Color? sheenStart,
    Color? sheenEnd,
    Color? inputFill,
    Color? inputFocus,
    Color? switchTrack,
    Color? secondaryGlassFill,
    Color? secondaryGlassBorder,
  }) {
    return AppColorExtension(
      primaryFixed: primaryFixed ?? this.primaryFixed,
      primaryFixedDim: primaryFixedDim ?? this.primaryFixedDim,
      onPrimaryFixed: onPrimaryFixed ?? this.onPrimaryFixed,
      onPrimaryFixedVariant:
          onPrimaryFixedVariant ?? this.onPrimaryFixedVariant,
      secondaryFixed: secondaryFixed ?? this.secondaryFixed,
      secondaryFixedDim: secondaryFixedDim ?? this.secondaryFixedDim,
      onSecondaryFixed: onSecondaryFixed ?? this.onSecondaryFixed,
      onSecondaryFixedVariant:
          onSecondaryFixedVariant ?? this.onSecondaryFixedVariant,
      tertiaryFixed: tertiaryFixed ?? this.tertiaryFixed,
      tertiaryFixedDim: tertiaryFixedDim ?? this.tertiaryFixedDim,
      onTertiaryFixed: onTertiaryFixed ?? this.onTertiaryFixed,
      onTertiaryFixedVariant:
          onTertiaryFixedVariant ?? this.onTertiaryFixedVariant,
      income: income ?? this.income,
      onIncome: onIncome ?? this.onIncome,
      expense: expense ?? this.expense,
      onExpense: onExpense ?? this.onExpense,
      figureMuted: figureMuted ?? this.figureMuted,
      graphite: graphite ?? this.graphite,
      champagne: champagne ?? this.champagne,
      alabaster: alabaster ?? this.alabaster,
      canvas: canvas ?? this.canvas,
      cta: cta ?? this.cta,
      onCta: onCta ?? this.onCta,
      surfaceTranslucent: surfaceTranslucent ?? this.surfaceTranslucent,
      glassBorder: glassBorder ?? this.glassBorder,
      level1Fill: level1Fill ?? this.level1Fill,
      level1Border: level1Border ?? this.level1Border,
      level1Shadow: level1Shadow ?? this.level1Shadow,
      level2Fill: level2Fill ?? this.level2Fill,
      level2Border: level2Border ?? this.level2Border,
      level2Shadow: level2Shadow ?? this.level2Shadow,
      level2ShadowSoft: level2ShadowSoft ?? this.level2ShadowSoft,
      level3Fill: level3Fill ?? this.level3Fill,
      level3Shadow: level3Shadow ?? this.level3Shadow,
      sheenStart: sheenStart ?? this.sheenStart,
      sheenEnd: sheenEnd ?? this.sheenEnd,
      inputFill: inputFill ?? this.inputFill,
      inputFocus: inputFocus ?? this.inputFocus,
      switchTrack: switchTrack ?? this.switchTrack,
      secondaryGlassFill: secondaryGlassFill ?? this.secondaryGlassFill,
      secondaryGlassBorder: secondaryGlassBorder ?? this.secondaryGlassBorder,
    );
  }

  @override
  ThemeExtension<AppColorExtension> lerp(
    covariant ThemeExtension<AppColorExtension>? other,
    double t,
  ) {
    if (other is! AppColorExtension) return this;
    return AppColorExtension(
      primaryFixed: Color.lerp(primaryFixed, other.primaryFixed, t)!,
      primaryFixedDim: Color.lerp(primaryFixedDim, other.primaryFixedDim, t)!,
      onPrimaryFixed: Color.lerp(onPrimaryFixed, other.onPrimaryFixed, t)!,
      onPrimaryFixedVariant: Color.lerp(
        onPrimaryFixedVariant,
        other.onPrimaryFixedVariant,
        t,
      )!,
      secondaryFixed: Color.lerp(secondaryFixed, other.secondaryFixed, t)!,
      secondaryFixedDim: Color.lerp(
        secondaryFixedDim,
        other.secondaryFixedDim,
        t,
      )!,
      onSecondaryFixed: Color.lerp(
        onSecondaryFixed,
        other.onSecondaryFixed,
        t,
      )!,
      onSecondaryFixedVariant: Color.lerp(
        onSecondaryFixedVariant,
        other.onSecondaryFixedVariant,
        t,
      )!,
      tertiaryFixed: Color.lerp(tertiaryFixed, other.tertiaryFixed, t)!,
      tertiaryFixedDim: Color.lerp(
        tertiaryFixedDim,
        other.tertiaryFixedDim,
        t,
      )!,
      onTertiaryFixed: Color.lerp(onTertiaryFixed, other.onTertiaryFixed, t)!,
      onTertiaryFixedVariant: Color.lerp(
        onTertiaryFixedVariant,
        other.onTertiaryFixedVariant,
        t,
      )!,
      income: Color.lerp(income, other.income, t)!,
      onIncome: Color.lerp(onIncome, other.onIncome, t)!,
      expense: Color.lerp(expense, other.expense, t)!,
      onExpense: Color.lerp(onExpense, other.onExpense, t)!,
      figureMuted: Color.lerp(figureMuted, other.figureMuted, t)!,
      graphite: Color.lerp(graphite, other.graphite, t)!,
      champagne: Color.lerp(champagne, other.champagne, t)!,
      alabaster: Color.lerp(alabaster, other.alabaster, t)!,
      canvas: Color.lerp(canvas, other.canvas, t)!,
      cta: Color.lerp(cta, other.cta, t)!,
      onCta: Color.lerp(onCta, other.onCta, t)!,
      surfaceTranslucent: Color.lerp(
        surfaceTranslucent,
        other.surfaceTranslucent,
        t,
      )!,
      glassBorder: Color.lerp(glassBorder, other.glassBorder, t)!,
      level1Fill: Color.lerp(level1Fill, other.level1Fill, t)!,
      level1Border: Color.lerp(level1Border, other.level1Border, t)!,
      level1Shadow: Color.lerp(level1Shadow, other.level1Shadow, t)!,
      level2Fill: Color.lerp(level2Fill, other.level2Fill, t)!,
      level2Border: Color.lerp(level2Border, other.level2Border, t)!,
      level2Shadow: Color.lerp(level2Shadow, other.level2Shadow, t)!,
      level2ShadowSoft: Color.lerp(
        level2ShadowSoft,
        other.level2ShadowSoft,
        t,
      )!,
      level3Fill: Color.lerp(level3Fill, other.level3Fill, t)!,
      level3Shadow: Color.lerp(level3Shadow, other.level3Shadow, t)!,
      sheenStart: Color.lerp(sheenStart, other.sheenStart, t)!,
      sheenEnd: Color.lerp(sheenEnd, other.sheenEnd, t)!,
      inputFill: Color.lerp(inputFill, other.inputFill, t)!,
      inputFocus: Color.lerp(inputFocus, other.inputFocus, t)!,
      switchTrack: Color.lerp(switchTrack, other.switchTrack, t)!,
      secondaryGlassFill: Color.lerp(
        secondaryGlassFill,
        other.secondaryGlassFill,
        t,
      )!,
      secondaryGlassBorder: Color.lerp(
        secondaryGlassBorder,
        other.secondaryGlassBorder,
        t,
      )!,
    );
  }
}
