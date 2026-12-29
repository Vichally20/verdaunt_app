import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/dashboard_routes.dart';
import 'package:verdaunt_app/core/routes/modules/product_routes.dart';
import 'package:verdaunt_app/features/products/presentation/product_args.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/onboarding/onboarding_demo.dart';
import 'package:verdaunt_app/features/onboarding/presentation/widgets/onboarding_kit.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// Launch checklist after setup.
class ReadyPage extends StatefulWidget {
  const ReadyPage({super.key});

  @override
  State<ReadyPage> createState() => _ReadyPageState();
}

class _ReadyPageState extends State<ReadyPage> {
  bool get _product => OnboardingProgress.product;

  /// Opens the real add-product flow; saving there ticks the step.
  Future<void> _addProduct() async {
    await Get.toNamed(
      ProductRoutes.form,
      arguments: const ProductFormArgs(fromOnboarding: true),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final steps = [
      (label: 'Business profile', done: OnboardingProgress.business),
      (label: 'WhatsApp', done: OnboardingProgress.whatsapp),
      (label: 'Payout account', done: OnboardingProgress.payout),
    ];
    final done = steps.where((s) => s.done).length + (_product ? 1 : 0);
    final total = steps.length + 1;

    return OnboardingScaffold(
      title: "You're set, ${OnboardingDemo.ownerFirstName}",
      subtitle: '$done of $total done',
      primaryLabel: 'Go to dashboard',
      onPrimary: () => Get.offAllNamed(DashboardRoutes.home),
      children: [
        Center(child: ProgressRing(value: done / total, size: 140)),
        const SizedBox(height: AppSpacing.xl),
        AppCard(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            children: [
              for (final s in steps)
                ListRow(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  leading: _Tick(done: s.done),
                  title: s.label,
                  trailingWidget: s.done
                      ? null
                      : Text(
                          'Later',
                          style: AppTypography.bodySm.copyWith(
                            color: context.palette.outline,
                          ),
                        ),
                ),
              ListRow(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                leading: _Tick(done: _product),
                title: 'First product',
                trailingWidget: _product
                    ? null
                    : AppButton(
                        label: 'Add',
                        icon: Icons.add_rounded,
                        small: true,
                        onPressed: _addProduct,
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Tick extends StatelessWidget {
  const _Tick({required this.done});

  final bool done;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done
            ? context.palette.graphite
            : context.palette.surfaceContainer,
      ),
      child: done
          ? Icon(
              Icons.check_rounded,
              size: 18,
              color: context.palette.onPrimary,
            )
          : null,
    );
  }
}
