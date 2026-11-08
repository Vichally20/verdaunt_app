import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

/// Frameless list row: leading mark, title over subtitle, trailing value.
class ListRow extends StatelessWidget {
  const ListRow({
    super.key,
    required this.title,
    this.leading,
    this.subtitle,
    this.trailing,
    this.trailingCaption,
    this.trailingWidget,
    this.trailingColor,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppSpacing.margin,
      vertical: 14,
    ),
    this.titleWeight = FontWeight.w500,
  });

  final String title;
  final Widget? leading;
  final String? subtitle;
  final String? trailing;
  final String? trailingCaption;
  final Widget? trailingWidget;
  final Color? trailingColor;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final FontWeight titleWeight;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: Row(
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 14)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodyLg.copyWith(
                      fontWeight: titleWeight,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodyMd.copyWith(
                        color: context.palette.outline,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null || trailingCaption != null) ...[
              const SizedBox(width: AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (trailing != null)
                    Text(
                      trailing!,
                      style: AppTypography.bodyLg.copyWith(
                        fontWeight: FontWeight.w600,
                        color: trailingColor ?? context.palette.onSurface,
                      ),
                    ),
                  if (trailingCaption != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      trailingCaption!,
                      style: AppTypography.bodySm.copyWith(
                        color: context.palette.outline,
                      ),
                    ),
                  ],
                ],
              ),
            ],
            if (trailingWidget != null) ...[
              const SizedBox(width: AppSpacing.sm),
              trailingWidget!,
            ],
          ],
        ),
      ),
    );
  }
}

/// 44px pebble holding a monoline icon.
class IconPebble extends StatelessWidget {
  const IconPebble({
    super.key,
    required this.icon,
    this.size = 44,
    this.color,
    this.iconColor,
  });

  final IconData icon;
  final double size;
  final Color? color;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color ?? context.palette.surfaceContainer,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: size * 0.45,
        color: iconColor ?? context.palette.onSurface,
      ),
    );
  }
}
