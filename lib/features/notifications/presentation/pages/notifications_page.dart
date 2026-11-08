import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/utilities/money.dart';
import 'package:verdaunt_app/features/notifications/domain/dto/app_notification.dart';
import 'package:verdaunt_app/features/notifications/presentation/controller/notifications_controller.dart';
import 'package:verdaunt_app/shared/shared.dart';

class NotificationsPage extends GetView<NotificationsController> {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          final items = controller.visible;
          final sections = <String, List<AppNotification>>{};
          for (final item in items) {
            sections.putIfAbsent(item.section, () => []).add(item);
          }

          return ListView(
            padding: const EdgeInsets.only(bottom: AppSpacing.xl),
            children: [
              ScreenHeader(
                title: 'Notifications',
                trailing: AppIconButton(
                  icon: Icons.done_all_rounded,
                  tooltip: 'Mark all read',
                  onPressed: controller.hasUnread
                      ? controller.markAllRead
                      : null,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              FilterPills<NotificationFilter>(
                options: NotificationFilter.values,
                selected: controller.filter.value,
                onSelected: (value) => controller.filter.value = value,
                labelOf: _filterLabel,
              ),
              if (items.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Center(
                    child: Text(
                      'Nothing here yet',
                      style: AppTypography.bodyMd.copyWith(
                        color: context.palette.outline,
                      ),
                    ),
                  ),
                ),
              for (final entry in sections.entries) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.margin + 4,
                    AppSpacing.xl,
                    AppSpacing.margin,
                    AppSpacing.gutterSm,
                  ),
                  child: Eyebrow(entry.key),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.margin,
                  ),
                  child: AppCard(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      children: [
                        for (final item in entry.value)
                          _NotificationRow(
                            item: item,
                            onTap: () => controller.markRead(item.id),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          );
        }),
      ),
    );
  }

  String _filterLabel(NotificationFilter filter) {
    return switch (filter) {
      NotificationFilter.all => 'All',
      NotificationFilter.payments => 'Payments',
      NotificationFilter.stock => 'Stock',
      NotificationFilter.chats => 'Chats',
    };
  }
}

class _NotificationRow extends StatelessWidget {
  const _NotificationRow({required this.item, required this.onTap});

  final AppNotification item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (icon, fill, ink) = _mark(context, item.kind);
    final amount = item.amount;

    return ListRow(
      onTap: onTap,
      leading: Stack(
        clipBehavior: Clip.none,
        children: [
          IconPebble(icon: icon, color: fill, iconColor: ink),
          if (!item.read)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: context.palette.expense,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: context.palette.surfaceContainerLowest,
                    width: 2,
                  ),
                ),
              ),
            ),
        ],
      ),
      title: item.title,
      titleWeight: item.read ? FontWeight.w500 : FontWeight.w600,
      subtitle: item.body,
      trailing: amount == null
          ? null
          : '${amount > 0 ? '+' : '−'}${formatNaira(amount.abs())}',
      trailingColor: amount != null && amount > 0
          ? context.palette.income
          : context.palette.onSurface,
      trailingCaption: item.timeLabel,
    );
  }

  (IconData, Color, Color) _mark(BuildContext context, NotificationKind kind) {
    return switch (kind) {
      NotificationKind.payment => (
        Icons.south_west_rounded,
        context.palette.incomeFill,
        context.palette.income,
      ),
      NotificationKind.stock => (
        Icons.inventory_2_outlined,
        context.palette.expenseFill,
        context.palette.expense,
      ),
      NotificationKind.chat => (
        Icons.chat_bubble_outline_rounded,
        context.palette.tertiaryFixed,
        context.palette.onTertiaryFixedVariant,
      ),
      NotificationKind.bank => (
        Icons.sync_alt_rounded,
        context.palette.surfaceContainer,
        context.palette.onSurface,
      ),
      NotificationKind.payout => (
        Icons.north_east_rounded,
        context.palette.surfaceContainer,
        context.palette.onSurface,
      ),
    };
  }
}
