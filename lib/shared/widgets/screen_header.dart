import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

import 'app_button.dart';

/// Pushed-screen top bar: round back button, title, optional trailing action.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    this.title,
    this.trailing,
    this.onBack,
    this.showBack = true,
    this.backIcon = Icons.arrow_back,
    this.backTooltip = 'Back',
  });

  final String? title;
  final Widget? trailing;
  final VoidCallback? onBack;
  final bool showBack;

  /// Use a close icon for screens that dismiss rather than go back.
  final IconData backIcon;
  final String backTooltip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.margin,
        AppSpacing.sm,
        AppSpacing.margin,
        AppSpacing.sm,
      ),
      child: SizedBox(
        height: 44,
        child: Row(
          children: [
            if (showBack)
              AppIconButton(
                icon: backIcon,
                tooltip: backTooltip,
                onPressed: onBack ?? Get.back,
              )
            else
              const SizedBox(width: 44),
            Expanded(
              child: title == null
                  ? const SizedBox.shrink()
                  : Text(
                      title!,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.headlineSm,
                    ),
            ),
            trailing ?? const SizedBox(width: 44),
          ],
        ),
      ),
    );
  }
}

/// Tab-root title: large Manrope heading with optional trailing actions.
class PageTitle extends StatelessWidget {
  const PageTitle({super.key, required this.title, this.trailing = const []});

  final String title;
  final List<Widget> trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.margin,
        AppSpacing.md,
        AppSpacing.margin,
        AppSpacing.lg,
      ),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTypography.headlineLg)),
          for (var i = 0; i < trailing.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.sm),
            trailing[i],
          ],
        ],
      ),
    );
  }
}
