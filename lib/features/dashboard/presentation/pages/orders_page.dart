import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/shell/main_shell.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/utilities/money.dart';
import 'package:verdaunt_app/features/dashboard/domain/dashboard.dart';
import 'package:verdaunt_app/features/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:verdaunt_app/shared/shared.dart';

class OrdersPage extends GetView<DashboardController> {
  const OrdersPage({super.key});

  static const _filters = <OrderStatus?>[
    null,
    OrderStatus.pending,
    OrderStatus.paid,
    OrderStatus.ready,
    OrderStatus.delivered,
  ];

  @override
  Widget build(BuildContext context) {
    final data = controller.dashboard;

    return SafeArea(
      bottom: false,
      child: Obx(() {
        final orders = controller.visibleOrders;
        return ListView(
          padding: const EdgeInsets.only(bottom: shellDockClearance),
          children: [
            const PageTitle(title: 'Orders'),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.margin,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Eyebrow('This month'),
                  const SizedBox(height: AppSpacing.sm),
                  AmountText(data.monthVolume, size: 36),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            FilterPills<OrderStatus?>(
              options: _filters,
              selected: controller.orderFilter.value,
              onSelected: (value) => controller.orderFilter.value = value,
              labelOf: (status) => status == null ? 'All' : statusLabel(status),
              countOf: controller.countFor,
            ),
            const SizedBox(height: AppSpacing.lg),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.margin,
              ),
              child: AppCard(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: orders.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Text(
                          'No orders here',
                          style: AppTypography.bodyMd.copyWith(
                            color: context.palette.outline,
                          ),
                        ),
                      )
                    : Column(
                        children: [
                          for (final order in orders) _OrderRow(order: order),
                        ],
                      ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _OrderRow extends StatelessWidget {
  const _OrderRow({required this.order});

  final StoreOrder order;

  @override
  Widget build(BuildContext context) {
    return ListRow(
      leading: AppAvatar(initials: order.initials),
      title: order.customer,
      subtitle: order.item,
      onTap: () => _showOrder(context),
      trailingWidget: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            formatNaira(order.amount),
            style: AppTypography.bodyLg.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          StatusChip(
            label: statusLabel(order.status),
            tone: statusTone(order.status),
          ),
        ],
      ),
    );
  }

  void _showOrder(BuildContext context) {
    AppBottomSheet.show<void>(
      context: context,
      title: '#${order.id}',
      builder: (sheetContext) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          AmountText(order.amount, size: 36, decimals: true),
          const SizedBox(height: AppSpacing.sm),
          Align(
            alignment: Alignment.centerLeft,
            child: StatusChip(
              label: statusLabel(order.status),
              tone: statusTone(order.status),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            flat: true,
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              children: [
                ListRow(title: 'Customer', trailing: order.customer),
                ListRow(title: 'Item', trailing: order.item),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppButton(
            label: order.status == OrderStatus.pending
                ? 'Send payment link'
                : 'Share receipt',
            expand: true,
            onPressed: () => Navigator.of(sheetContext).pop(),
          ),
        ],
      ),
    );
  }
}

String statusLabel(OrderStatus status) {
  return switch (status) {
    OrderStatus.pending => 'Pending',
    OrderStatus.paid => 'Paid',
    OrderStatus.ready => 'Ready',
    OrderStatus.delivered => 'Delivered',
  };
}

ChipTone statusTone(OrderStatus status) {
  return switch (status) {
    OrderStatus.pending => ChipTone.warning,
    OrderStatus.paid => ChipTone.positive,
    OrderStatus.ready => ChipTone.neutral,
    OrderStatus.delivered => ChipTone.neutral,
  };
}
