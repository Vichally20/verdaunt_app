import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

/// Soft white panel. No border; depth comes from a faint ambient shadow.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.margin),
    this.onTap,
    this.color,
    this.radius = 28,
    this.flat = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;
  final double radius;

  /// Drops the shadow, for panels nested on a tinted surface.
  final bool flat;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: flat ? null : AppShadows.soft,
      ),
      child: Material(
        color: color ?? context.palette.surfaceContainerLowest,
        borderRadius: borderRadius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

abstract final class AppShadows {
  static const soft = [
    BoxShadow(
      color: Color(0x0D2C2D30),
      blurRadius: 24,
      spreadRadius: -4,
      offset: Offset(0, 8),
    ),
  ];

  static const floating = [
    BoxShadow(
      color: Color(0x1F2C2D30),
      blurRadius: 40,
      spreadRadius: -8,
      offset: Offset(0, 16),
    ),
  ];
}
