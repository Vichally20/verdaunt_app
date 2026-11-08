import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:verdaunt_app/shared/shared.dart';

class LowStockPage extends GetView<DashboardController> {
  const LowStockPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = controller.dashboard.lowStock;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: AppSpacing.xl),
          children: [
            const ScreenHeader(title: 'Low stock'),
            const SizedBox(height: AppSpacing.md),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.margin,
              ),
              child: AppCard(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  children: [
                    for (final item in items)
                      ListRow(
                        leading: const IconPebble(
                          icon: Icons.inventory_2_outlined,
                        ),
                        title: item.name,
                        trailingWidget: StatusChip(
                          label: '${item.left} left',
                          tone: ChipTone.negative,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
