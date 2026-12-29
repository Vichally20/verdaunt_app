import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

/// White receipt card with a perforation between [header] and [body].
///
/// The side notches are real cut-outs, so whatever sits behind the card
/// shows through them. The shadow follows the notched outline.
class TicketCard extends StatefulWidget {
  const TicketCard({
    super.key,
    required this.header,
    required this.body,
    this.radius = 28,
    this.notchRadius = 12,
  });

  final Widget header;
  final Widget body;
  final double radius;
  final double notchRadius;

  @override
  State<TicketCard> createState() => _TicketCardState();
}

class _TicketCardState extends State<TicketCard> {
  double? _seamY;

  void _onHeaderSize(Size size) {
    if (_seamY == size.height) return;
    setState(() => _seamY = size.height);
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _TicketPainter(
        seamY: _seamY,
        radius: widget.radius,
        notchRadius: widget.notchRadius,
        fill: context.palette.surfaceContainerLowest,
        perforation: AppColors.surfaceContainerHighest,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _MeasureSize(onChange: _onHeaderSize, child: widget.header),
          widget.body,
        ],
      ),
    );
  }
}

class _TicketPainter extends CustomPainter {
  _TicketPainter({
    required this.seamY,
    required this.radius,
    required this.notchRadius,
    required this.fill,
    required this.perforation,
  });

  final double? seamY;
  final double radius;
  final double notchRadius;
  final Color fill;
  final Color perforation;

  static const _shadow = Color(0x1F2C2D30);

  @override
  void paint(Canvas canvas, Size size) {
    var outline = Path()
      ..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)),
      );

    final y = seamY;
    if (y != null) {
      final notches = Path()
        ..addOval(Rect.fromCircle(center: Offset(0, y), radius: notchRadius))
        ..addOval(
          Rect.fromCircle(center: Offset(size.width, y), radius: notchRadius),
        );
      outline = Path.combine(PathOperation.difference, outline, notches);
    }

    canvas.drawPath(
      outline.shift(const Offset(0, 16)),
      Paint()
        ..color = _shadow
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
    );
    canvas.drawPath(outline, Paint()..color = fill);

    if (y != null) {
      final dash = Paint()
        ..color = perforation
        ..strokeWidth = 1.5;
      const inset = 24.0, on = 5.0, off = 4.0;
      for (var x = inset; x < size.width - inset; x += on + off) {
        final end = (x + on).clamp(x, size.width - inset);
        canvas.drawLine(Offset(x, y), Offset(end, y), dash);
      }
    }
  }

  @override
  bool shouldRepaint(_TicketPainter old) =>
      old.seamY != seamY ||
      old.radius != radius ||
      old.notchRadius != notchRadius ||
      old.fill != fill ||
      old.perforation != perforation;
}

/// Reports its child's size after layout.
class _MeasureSize extends SingleChildRenderObjectWidget {
  const _MeasureSize({required this.onChange, required super.child});

  final ValueChanged<Size> onChange;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderMeasureSize(onChange);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderMeasureSize renderObject,
  ) {
    renderObject.onChange = onChange;
  }
}

class _RenderMeasureSize extends RenderProxyBox {
  _RenderMeasureSize(this.onChange);

  ValueChanged<Size> onChange;
  Size? _last;

  @override
  void performLayout() {
    super.performLayout();
    if (size == _last) return;
    _last = size;
    final reported = size;
    WidgetsBinding.instance.addPostFrameCallback((_) => onChange(reported));
  }
}
