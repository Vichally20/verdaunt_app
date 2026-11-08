import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/utilities/money.dart';
import 'package:verdaunt_app/features/dashboard/domain/dashboard.dart';
import 'package:verdaunt_app/features/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:verdaunt_app/shared/shared.dart';

class ReconcilePage extends GetView<DashboardController> {
  const ReconcilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          final pending = controller.alerts.toList();
          return ListView(
            padding: const EdgeInsets.only(bottom: AppSpacing.xl),
            children: [
              const ScreenHeader(title: 'Match transfers'),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.margin,
                  AppSpacing.lg,
                  AppSpacing.margin,
                  AppSpacing.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Eyebrow('Unassigned'),
                    const SizedBox(height: AppSpacing.sm),
                    AmountText(alertTotal(pending), size: 40),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      controller.alertLabel,
                      style: AppTypography.bodyMd.copyWith(
                        color: context.palette.outline,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.margin,
                ),
                child: pending.isEmpty
                    ? const _AllClear()
                    : AppCard(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Column(
                          children: [
                            for (final alert in pending)
                              _AlertRow(alert: alert),
                          ],
                        ),
                      ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _AlertRow extends GetView<DashboardController> {
  const _AlertRow({required this.alert});

  final BankAlert alert;

  @override
  Widget build(BuildContext context) {
    return ListRow(
      leading: const IconPebble(icon: Icons.account_balance_outlined),
      title: alert.bank,
      subtitle: formatNaira(alert.amount),
      trailingWidget: AppButton(
        label: 'Match',
        small: true,
        onPressed: () => controller.matchAlert(alert.id),
      ),
    );
  }
}

class _AllClear extends StatelessWidget {
  const _AllClear();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        children: [
          IconPebble(
            icon: Icons.check_rounded,
            size: 56,
            color: context.palette.incomeFill,
            iconColor: context.palette.income,
          ),
          const SizedBox(height: AppSpacing.md),
          const Text('You\'re all caught up', style: AppTypography.headlineSm),
        ],
      ),
    );
  }
}
