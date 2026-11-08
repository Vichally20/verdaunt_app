import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/dashboard/domain/dashboard.dart';
import 'package:verdaunt_app/shared/shared.dart';

class ActivityList extends StatelessWidget {
  const ActivityList({super.key, required this.items});

  final List<ActivityItem> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Text(
          'No activity yet',
          style: AppTypography.bodyMd.copyWith(color: context.palette.outline),
        ),
      );
    }

    return Column(
      children: [
        for (final item in items)
          ListRow(
            leading: AppAvatar(initials: item.initials),
            title: item.name,
            subtitle: item.subtitle,
            trailing: item.amountLabel,
            trailingColor: item.showPlus
                ? context.palette.income
                : context.palette.onSurface,
            trailingCaption: item.timeLabel,
          ),
      ],
    );
  }
}
