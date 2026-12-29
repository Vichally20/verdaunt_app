import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/dashboard_routes.dart';
import 'package:verdaunt_app/core/routes/modules/product_routes.dart';
import 'package:verdaunt_app/features/products/presentation/product_args.dart';
import 'package:verdaunt_app/features/products/presentation/widgets/products_tab.dart';
import 'package:verdaunt_app/core/shell/main_shell.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/utilities/money.dart';
import 'package:verdaunt_app/features/dashboard/data/documents_local_datasource.dart';
import 'package:verdaunt_app/features/dashboard/domain/dashboard.dart';
import 'package:verdaunt_app/features/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// Orders tab: an Orders | Products switch over the order list or catalogue.
class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  bool _products = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.margin,
              AppSpacing.md,
              AppSpacing.margin,
              AppSpacing.lg,
            ),
            child: Row(
              children: [
                Expanded(
                  child: SegmentedSwitch(
                    labels: const ['Orders', 'Products'],
                    selected: _products ? 1 : 0,
                    onChanged: (i) => setState(() => _products = i == 1),
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                AppIconButton(
                  icon: Icons.add_rounded,
                  tooltip: _products ? 'Add product' : 'New sale',
                  dark: true,
                  size: 48,
                  onPressed: () => _products
                      ? Get.toNamed(
                          ProductRoutes.form,
                          arguments: const ProductFormArgs(),
                        )
                      : Get.toNamed(DashboardRoutes.record),
                ),
              ],
            ),
          ),
          Expanded(
            child: _products ? const ProductsTab() : const _OrdersList(),
          ),
        ],
      ),
    );
  }
}

class _OrdersList extends GetView<DashboardController> {
  const _OrdersList();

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

    return Obx(() {
      final orders = controller.visibleOrders;
      return ListView(
        padding: const EdgeInsets.only(bottom: shellDockClearance),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.margin),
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
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.margin),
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
    });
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

  void _openInvoice(BuildContext sheetContext, {required bool paymentLink}) {
    Navigator.of(sheetContext).pop();
    Get.toNamed(
      DashboardRoutes.invoice,
      arguments: const DocumentsLocalDatasource().invoiceFor(
        order,
        paymentLink: paymentLink,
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
          if (order.status == OrderStatus.pending) ...[
            AppButton(
              label: 'Send payment link',
              expand: true,
              onPressed: () => _openInvoice(sheetContext, paymentLink: true),
            ),
            const SizedBox(height: AppSpacing.gutterSm),
            AppButton(
              label: 'Invoice with bank details',
              variant: AppButtonVariant.secondary,
              expand: true,
              onPressed: () => _openInvoice(sheetContext, paymentLink: false),
            ),
          ] else
            AppButton(
              label: 'Share receipt',
              expand: true,
              onPressed: () {
                Navigator.of(sheetContext).pop();
                Get.toNamed(
                  DashboardRoutes.receipt,
                  arguments: const DocumentsLocalDatasource().receiptFor(order),
                );
              },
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
