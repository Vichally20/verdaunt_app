import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/dashboard_routes.dart';
import 'package:verdaunt_app/core/routes/modules/onboarding_routes.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/onboarding/onboarding_demo.dart';
import 'package:verdaunt_app/features/onboarding/presentation/widgets/onboarding_kit.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// Large wordmark centred over the brand backdrop, pitch and sign-in
/// pinned to the bottom.
class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  void initState() {
    super.initState();
    OnboardingProgress.reset();
  }

  @override
  Widget build(BuildContext context) {
    void start() => Get.toNamed(OnboardingRoutes.business);

    return Scaffold(
      backgroundColor: context.palette.background,
      body: BrandBackdrop(
        child: SafeArea(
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
                        Align(
                          alignment: Alignment.centerRight,
                          child: AppTextLink(
                            label: 'Skip',
                            onTap: () => Get.offAllNamed(DashboardRoutes.home),
                          ),
                        ),
                        const Spacer(),
                        const SizedBox(height: AppSpacing.xl),
                        const Center(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: VerdauntWordmark(size: 44, glint: true),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        const Spacer(),
                        const Text(
                          'All your commerce,\nin one place.',
                          style: AppTypography.displayLg,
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
      ),
    );
  }
}
