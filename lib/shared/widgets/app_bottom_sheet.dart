import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

abstract final class AppBottomSheet {
  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    String? title,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: context.palette.background,
      elevation: 0,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (sheetContext) {
        final bottom = MediaQuery.viewInsetsOf(sheetContext).bottom;
        return Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.margin,
            12,
            AppSpacing.margin,
            AppSpacing.lg + bottom,
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: context.palette.outlineVariant,
                      borderRadius: AppRadius.borderFull,
                    ),
                  ),
                ),
                if (title != null) ...[
                  const SizedBox(height: AppSpacing.lg),
                  Text(title, style: AppTypography.headlineMd),
                ],
                const SizedBox(height: AppSpacing.lg),
                Flexible(child: builder(sheetContext)),
              ],
            ),
          ),
        );
      },
    );
  }
}
