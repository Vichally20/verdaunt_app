import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:verdaunt_app/features/dashboard/presentation/widgets/activity_list.dart';
import 'package:verdaunt_app/shared/shared.dart';

class LedgerPage extends GetView<DashboardController> {
  const LedgerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: AppSpacing.xl),
          children: [
            const ScreenHeader(title: 'Activity'),
            const SizedBox(height: AppSpacing.md),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.margin,
              ),
              child: AppCard(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Obx(
                  () => ActivityList(items: controller.activities.toList()),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
