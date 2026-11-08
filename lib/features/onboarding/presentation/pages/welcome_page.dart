import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/dashboard_routes.dart';
import 'package:verdaunt_app/core/routes/modules/onboarding_routes.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/onboarding/onboarding_demo.dart';
import 'package:verdaunt_app/features/onboarding/presentation/widgets/onboarding_kit.dart';
import 'package:verdaunt_app/shared/shared.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  bool _hidden = false;

  @override
  void initState() {
    super.initState();
    OnboardingProgress.reset();
  }

  @override
  Widget build(BuildContext context) {
    void start() => Get.toNamed(OnboardingRoutes.business);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.margin,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          const VerdauntWordmark(),
                          const Spacer(),
                          AppTextLink(
                            label: 'Skip',
                            onTap: () => Get.offAllNamed(DashboardRoutes.home),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      _PreviewCard(
                        hidden: _hidden,
                        onToggle: () => setState(() => _hidden = !_hidden),
                      ),
                      const Spacer(),
                      const SizedBox(height: AppSpacing.xl),
                      Text(
                        'All your commerce,\nin one place.',
                        style: AppTypography.displayLg.copyWith(fontSize: 36),
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      Text(
                        'Sell in chat. Get paid instantly.',
                        style: AppTypography.bodyLg.copyWith(
                          color: context.palette.outline,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      AppButton(
                        label: 'Continue with Google',
                        leading: const GoogleMark(),
                        expand: true,
                        onPressed: start,
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      AppButton(
                        label: 'Continue with Apple',
                        icon: Icons.apple,
                        variant: AppButtonVariant.secondary,
                        expand: true,
                        onPressed: start,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Center(
                        child: AppTextLink(
                          label: 'Have an account? ',
                          strong: 'Log in',
                          onTap: () => Get.toNamed(OnboardingRoutes.login),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A stacked glimpse of the product: balance up front, a ghost card behind.
class _PreviewCard extends StatelessWidget {
  const _PreviewCard({required this.hidden, required this.onToggle});

  final bool hidden;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: 20,
          right: 20,
          top: -12,
          bottom: 12,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: context.palette.surfaceContainerLowest.withValues(
                alpha: 0.6,
              ),
              borderRadius: BorderRadius.circular(28),
            ),
          ),
        ),
        AppCard(
          padding: const EdgeInsets.fromLTRB(24, 20, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const StatusChip(
                    label: 'Live',
                    tone: ChipTone.positive,
                    dot: true,
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: hidden ? 'Show balance' : 'Hide balance',
                    onPressed: onToggle,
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
              const SizedBox(height: AppSpacing.md),
              const Eyebrow('Available balance'),
              const SizedBox(height: AppSpacing.sm),
              AmountText(578395, size: 40, decimals: true, hidden: hidden),
              const SizedBox(height: AppSpacing.lg),
              ListRow(
                padding: EdgeInsets.zero,
                leading: IconPebble(
                  icon: Icons.south_west_rounded,
                  size: 40,
                  color: context.palette.incomeFill,
                  iconColor: context.palette.income,
                ),
                title: 'Blessing N.',
                subtitle: '2-in-1 Blender',
                trailing: '+₦48,500',
                trailingColor: context.palette.income,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
