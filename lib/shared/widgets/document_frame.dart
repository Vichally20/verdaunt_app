import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

import 'app_button.dart';

/// Wraps a shareable document so it can be captured as an image.
///
/// Always renders in the light theme, so a receipt looks the same to the
/// customer whatever mode the merchant uses. The padding leaves room for
/// the card's shadow inside the captured area.
class DocumentFrame extends StatelessWidget {
  const DocumentFrame({
    super.key,
    required this.captureKey,
    required this.child,
  });

  final GlobalKey captureKey;
  final Widget child;

  static final _lightTheme = AppTheme.light;

  /// Margin outside the frame that lines the card up with the screen gutter.
  static const outerInset = AppSpacing.margin - _framePadding;
  static const _framePadding = 16.0;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      key: captureKey,
      child: Theme(
        data: _lightTheme,
        child: DefaultTextStyle.merge(
          style: const TextStyle(color: AppColors.onSurface),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              _framePadding,
              8,
              _framePadding,
              36,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Secondary and primary pill side by side, primary slightly wider.
class DocumentActionBar extends StatelessWidget {
  const DocumentActionBar({
    super.key,
    required this.secondary,
    required this.primary,
  });

  final Widget secondary;
  final Widget primary;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 10, child: secondary),
        const SizedBox(width: AppSpacing.gutterSm),
        Expanded(flex: 13, child: primary),
      ],
    );
  }
}

/// Small pill that copies text and confirms with "Copied".
class CopyPill extends StatefulWidget {
  const CopyPill({
    super.key,
    required this.onCopy,
    this.label = 'Copy',
    this.large = false,
    this.icon = Icons.copy_rounded,
  });

  final VoidCallback onCopy;
  final String label;
  final bool large;
  final IconData icon;

  @override
  State<CopyPill> createState() => _CopyPillState();
}

class _CopyPillState extends State<CopyPill> {
  bool _copied = false;

  void _copy() {
    widget.onCopy();
    setState(() => _copied = true);
  }

  @override
  Widget build(BuildContext context) {
    return AppButton(
      label: _copied ? 'Copied' : widget.label,
      icon: _copied ? Icons.check_rounded : widget.icon,
      variant: AppButtonVariant.secondary,
      small: !widget.large,
      expand: widget.large,
      onPressed: _copy,
    );
  }
}
