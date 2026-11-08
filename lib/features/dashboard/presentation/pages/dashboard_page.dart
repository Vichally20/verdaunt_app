import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/dashboard_routes.dart';
import 'package:verdaunt_app/core/routes/modules/notification_routes.dart';
import 'package:verdaunt_app/core/shell/main_shell.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/utilities/money.dart';
import 'package:verdaunt_app/features/dashboard/domain/dashboard.dart';
import 'package:verdaunt_app/features/dashboard/domain/quick_record_args.dart';
import 'package:verdaunt_app/features/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:verdaunt_app/features/dashboard/presentation/widgets/activity_list.dart';
import 'package:verdaunt_app/features/notifications/presentation/controller/notifications_controller.dart';
import 'package:verdaunt_app/shared/shared.dart';

class DashboardPage extends GetView<DashboardController> {
  const DashboardPage({super.key, required this.onOpenTab});

  final ValueChanged<AppDestination> onOpenTab;

  @override
  Widget build(BuildContext context) {
    final data = controller.dashboard;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.margin,
          AppSpacing.md,
          AppSpacing.margin,
          shellDockClearance,
        ),
        children: [
          _Greeting(data: data),
          const SizedBox(height: AppSpacing.xl),
          const _SalesCard(),
          const SizedBox(height: AppSpacing.lg),
          const _QuickActions(),
          const SizedBox(height: AppSpacing.xl),
          const _MatchStrip(),
          Row(
            children: [
              Expanded(
                child: _StatTile(
                  label: 'To fulfil',
                  value: '${data.fulfillCount}',
                  caption: 'orders',
                  icon: Icons.inventory_2_outlined,
                  onTap: () => onOpenTab(AppDestination.orders),
                ),
              ),
              const SizedBox(width: AppSpacing.gutterSm),
              Expanded(
                child: _StatTile(
                  label: 'Low stock',
                  value: '${data.lowStock.length}',
                  caption: 'items',
                  icon: Icons.warning_amber_rounded,
                  alert: data.lowStock.isNotEmpty,
                  onTap: () => Get.toNamed(DashboardRoutes.lowStock),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          SectionHeader(
            title: 'Activity',
            actionLabel: 'See all',
            onAction: () => Get.toNamed(DashboardRoutes.ledger),
          ),
          const SizedBox(height: AppSpacing.gutterSm),
          AppCard(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Obx(
              () => ActivityList(items: controller.activities.take(3).toList()),
            ),
          ),
        ],
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({required this.data});

  final HomeDashboard data;

  @override
  Widget build(BuildContext context) {
    final notifications = Get.find<NotificationsController>();

    return Row(
      children: [
        AppAvatar(initials: data.profileInitials, size: 44, dark: true),
        const SizedBox(width: AppSpacing.gutterSm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _greeting(),
                style: AppTypography.bodySm.copyWith(
                  color: context.palette.outline,
                ),
              ),
              const SizedBox(height: 2),
              Text(data.storeName, style: AppTypography.headlineSm),
            ],
          ),
        ),
        Obx(
          () => AppIconButton(
            icon: Icons.notifications_none_rounded,
            tooltip: 'Notifications',
            dot: notifications.hasUnread,
            onPressed: () => Get.toNamed(NotificationRoutes.notifications),
          ),
        ),
      ],
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }
}

class _SalesCard extends GetView<DashboardController> {
  const _SalesCard();

  @override
  Widget build(BuildContext context) {
    final data = controller.dashboard;

    return AppCard(
      padding: const EdgeInsets.fromLTRB(24, 24, 16, 24),
      child: Obx(() {
        final hidden = controller.balanceHidden.value;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(child: Eyebrow("Today's sales")),
                IconButton(
                  tooltip: hidden ? 'Show balance' : 'Hide balance',
                  onPressed: controller.toggleBalance,
                  visualDensity: VisualDensity.compact,
                  icon: Icon(
                    hidden
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 18,
                    color: context.palette.outline,
                  ),
                ),
              ],
            ),
            AmountText(controller.salesToday, size: 44, hidden: hidden),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                StatusChip(
                  label: data.salesChangeLabel,
                  tone: ChipTone.positive,
                  icon: Icons.north_east_rounded,
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  'vs yesterday',
                  style: AppTypography.bodySm.copyWith(
                    color: context.palette.outline,
                  ),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _Action(
          icon: Icons.add_rounded,
          label: 'New sale',
          primary: true,
          onTap: () => _record(QuickRecordKind.manual),
        ),
        _Action(
          icon: Icons.mic_none_rounded,
          label: 'Voice',
          onTap: () => _record(QuickRecordKind.voice),
        ),
        _Action(
          icon: Icons.document_scanner_outlined,
          label: 'Scan',
          onTap: () => _record(QuickRecordKind.snap),
        ),
        _Action(
          icon: Icons.sync_alt_rounded,
          label: 'Match',
          onTap: () => Get.toNamed(DashboardRoutes.reconcile),
        ),
      ],
    );
  }

  void _record(QuickRecordKind kind) {
    Get.toNamed(DashboardRoutes.record, arguments: QuickRecordArgs(kind));
  }
}

class _Action extends StatelessWidget {
  const _Action({
    required this.icon,
    required this.label,
    required this.onTap,
    this.primary = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.borderDefault,
      child: SizedBox(
        width: 72,
        child: Column(
          children: [
            AppIconButton(
              icon: icon,
              size: 56,
              dark: primary,
              onPressed: onTap,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelMd.copyWith(
                color: context.palette.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Only shows while bank transfers are waiting to be matched.
class _MatchStrip extends GetView<DashboardController> {
  const _MatchStrip();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final alerts = controller.alerts;
      if (alerts.isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.gutterSm),
        child: AppCard(
          padding: const EdgeInsets.symmetric(vertical: 4),
          onTap: () => Get.toNamed(DashboardRoutes.reconcile),
          child: ListRow(
            leading: IconPebble(
              icon: Icons.sync_alt_rounded,
              color: context.palette.tertiaryFixed,
              iconColor: context.palette.onTertiaryFixedVariant,
            ),
            title: controller.alertLabel,
            subtitle: '${formatNaira(alertTotal(alerts))} unassigned',
            trailingWidget: Icon(
              Icons.chevron_right_rounded,
              color: context.palette.outline,
            ),
          ),
        ),
      );
    });
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.caption,
    required this.icon,
    required this.onTap,
    this.alert = false,
  });

  final String label;
  final String value;
  final String caption;
  final IconData icon;
  final VoidCallback onTap;
  final bool alert;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Eyebrow(label)),
              Icon(
                icon,
                size: 18,
                color: alert
                    ? context.palette.expense
                    : context.palette.outline,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text.rich(
            TextSpan(
              text: value,
              style: AppTypography.headlineLg.copyWith(
                fontWeight: FontWeight.w300,
              ),
              children: [
                TextSpan(
                  text: '  $caption',
                  style: AppTypography.bodyMd.copyWith(
                    color: context.palette.outline,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
