import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

import 'app_card.dart';

enum AppButtonVariant { primary, secondary, ghost }

/// Pill button. Large is the 56px screen CTA; small sits inside cards.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.leading,
    this.expand = false,
    this.small = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;

  /// Custom leading mark, such as a brand logo. Wins over [icon].
  final Widget? leading;
  final bool expand;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (variant) {
      AppButtonVariant.primary => (
        context.palette.graphite,
        context.palette.onPrimary,
      ),
      AppButtonVariant.secondary => (
        context.palette.surfaceContainerLowest,
        context.palette.onSurface,
      ),
      AppButtonVariant.ghost => (Colors.transparent, context.palette.onSurface),
    };
    final height = small ? 36.0 : 56.0;

    final button = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: AppRadius.borderFull,
        boxShadow: variant == AppButtonVariant.secondary && !small
            ? AppShadows.soft
            : null,
      ),
      child: Material(
        color: background,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(
            height: height,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: small ? 16 : 24),
              child: Row(
                mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: 10),
                  ] else if (icon != null) ...[
                    Icon(icon, size: small ? 16 : 18, color: foreground),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          (small ? AppTypography.labelMd : AppTypography.bodyLg)
                              .copyWith(
                                color: foreground,
                                fontWeight: FontWeight.w600,
                              ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    final child = onPressed == null
        ? Opacity(opacity: 0.35, child: button)
        : button;
    if (!expand) return child;
    return SizedBox(width: double.infinity, child: child);
  }
}

/// 44px circular icon action.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.tooltip,
    this.dot = false,
    this.dark = false,
    this.size = 44,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final bool dot;
  final bool dark;
  final double size;

  @override
  Widget build(BuildContext context) {
    final button = DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: dark ? null : AppShadows.soft,
      ),
      child: Material(
        color: dark
            ? context.palette.graphite
            : context.palette.surfaceContainerLowest,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(
            width: size,
            height: size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: dark
                      ? context.palette.onPrimary
                      : context.palette.onSurface,
                ),
                if (dot)
                  Positioned(
                    top: size * 0.24,
                    right: size * 0.26,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: context.palette.expense,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: context.palette.surfaceContainerLowest,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );

    if (tooltip == null) return button;
    return Tooltip(message: tooltip!, child: button);
  }
}

/// Plain text link, for secondary exits like "Skip for now".
class AppTextLink extends StatelessWidget {
  const AppTextLink({super.key, required this.label, this.onTap, this.strong});

  final String label;
  final VoidCallback? onTap;

  /// Optional emphasised tail, e.g. "Already have an account? **Log in**".
  final String? strong;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.borderFull,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Text.rich(
          TextSpan(
            text: label,
            style: AppTypography.bodyMd.copyWith(
              color: context.palette.outline,
            ),
            children: [
              if (strong != null)
                TextSpan(
                  text: strong,
                  style: AppTypography.bodyMd.copyWith(
                    color: context.palette.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
