import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

/// Brand background: warm ellipses, an orbit line and a frosted giant
/// "verdaunt", with [child] painted on top. Use as a Scaffold body.
///
/// Muted text drawn straight on the shapes would fall below 4.5:1, so
/// [child] gets a palette whose `outline` is lifted to `onSurfaceVariant`.
/// Cards inside still read fine with the darker grey.
class BrandBackdrop extends StatelessWidget {
  const BrandBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = context.palette;

    return Stack(
      fit: StackFit.expand,
      children: [
        const _BackdropShapes(),
        Theme(
          data: theme.copyWith(
            extensions: [
              for (final extension in theme.extensions.values)
                if (extension is! AppPalette) extension,
              palette.copyWith(outline: palette.onSurfaceVariant),
            ],
          ),
          child: child,
        ),
      ],
    );
  }
}

/// Laid out on the 390 × 844 design frame and scaled by screen width. Top
/// shapes hang from the top edge and bottom shapes from the bottom edge, so
/// taller phones keep both in view.
class _BackdropShapes extends StatelessWidget {
  const _BackdropShapes();

  static const _designWidth = 390.0;

  @override
  Widget build(BuildContext context) {
    final dark = context.isDarkMode;
    final upper = dark ? const Color(0xFF1F201E) : AppColors.champagne;
    final lower = dark ? const Color(0xFF292A29) : AppColors.alabaster;
    final orbit = dark ? const Color(0x14FFFFFF) : const Color(0x1A2C2D30);
    final glassFill = dark ? const Color(0x0FFFFFFF) : const Color(0x61FFFFFF);
    final glassEdge = dark ? const Color(0x29FFFFFF) : const Color(0xD9FFFFFF);

    return LayoutBuilder(
      builder: (context, constraints) {
        final s = constraints.maxWidth / _designWidth;

        return ClipRect(
          child: Stack(
            children: [
              Positioned(
                left: -140 * s,
                top: -220 * s,
                child: _Ellipse(
                  width: 520 * s,
                  height: 600 * s,
                  degrees: 24,
                  color: upper,
                ),
              ),
              Positioned(
                left: -80 * s,
                bottom: -176 * s,
                child: _Ellipse(
                  width: 620 * s,
                  height: 520 * s,
                  degrees: -14,
                  color: lower,
                ),
              ),
              Positioned(
                left: -60 * s,
                top: -90 * s,
                child: _Ellipse(
                  width: 510 * s,
                  height: 1020 * s,
                  degrees: 14,
                  stroke: orbit,
                ),
              ),
              Positioned(
                left: -93 * s,
                bottom: -291 * s,
                child: _GlassWordmark(
                  size: 860 * s,
                  fill: glassFill,
                  edge: glassEdge,
                  dark: dark,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Ellipse extends StatelessWidget {
  const _Ellipse({
    required this.width,
    required this.height,
    required this.degrees,
    this.color,
    this.stroke,
  });

  final double width;
  final double height;
  final double degrees;
  final Color? color;
  final Color? stroke;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: degrees * math.pi / 180,
      child: SizedBox(
        width: width,
        height: height,
        child: DecoratedBox(
          decoration: ShapeDecoration(
            color: color,
            shape: OvalBorder(
              side: stroke == null
                  ? BorderSide.none
                  : BorderSide(color: stroke!, width: 1.5),
            ),
          ),
        ),
      ),
    );
  }
}

/// "verdaunt" so large only the top of the v shows, in frosted glass.
class _GlassWordmark extends StatelessWidget {
  const _GlassWordmark({
    required this.size,
    required this.fill,
    required this.edge,
    required this.dark,
  });

  final double size;
  final Color fill;
  final Color edge;
  final bool dark;

  static const _word = 'verdaunt';

  @override
  Widget build(BuildContext context) {
    final base = TextStyle(
      fontFamily: AppTypography.fontFamilyDisplay,
      fontWeight: FontWeight.w600,
      fontSize: size,
      height: 0.8,
      letterSpacing: -size * 0.0465,
    );

    return ExcludeSemantics(
      child: Stack(
        children: [
          Text(
            _word,
            maxLines: 1,
            softWrap: false,
            style: base.copyWith(
              color: fill,
              shadows: dark
                  ? null
                  : const [
                      Shadow(
                        color: Color(0x142C2D30),
                        blurRadius: 60,
                        offset: Offset(0, 24),
                      ),
                    ],
            ),
          ),
          Text(
            _word,
            maxLines: 1,
            softWrap: false,
            style: base.copyWith(
              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = 2
                ..color = edge,
            ),
          ),
        ],
      ),
    );
  }
}
