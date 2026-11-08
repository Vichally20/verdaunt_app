import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/onboarding_routes.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/onboarding/onboarding_demo.dart';
import 'package:verdaunt_app/features/onboarding/presentation/widgets/onboarding_kit.dart';
import 'package:verdaunt_app/shared/shared.dart';

class BusinessProfilePage extends StatefulWidget {
  const BusinessProfilePage({super.key});

  @override
  State<BusinessProfilePage> createState() => _BusinessProfilePageState();
}

class _BusinessProfilePageState extends State<BusinessProfilePage> {
  static const _categories = [
    'Fashion',
    'Food',
    'Beauty',
    'Electronics',
    'Home',
  ];
  static const _cities = ['Lagos', 'Abuja', 'Port Harcourt', 'Ibadan'];

  final _name = TextEditingController(text: OnboardingDemo.businessName);
  String _category = _categories.first;
  String _city = _cities.first;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      step: 1,
      title: 'Your business',
      subtitle: 'Shown on invoices and receipts.',
      primaryLabel: 'Continue',
      onPrimary: () {
        OnboardingProgress.business = true;
        Get.toNamed(OnboardingRoutes.whatsapp);
      },
      children: [
        const _LogoPicker(),
        const SizedBox(height: AppSpacing.xl),
        AppTextField(
          label: 'Business name',
          controller: _name,
          textCapitalization: TextCapitalization.words,
        ),
        const SizedBox(height: AppSpacing.xl),
        const FieldCaption('Category'),
        ChoiceWrap(
          options: _categories,
          selected: _category,
          onSelected: (value) => setState(() => _category = value),
        ),
        const SizedBox(height: AppSpacing.xl),
        const FieldCaption('City'),
        ChoiceWrap(
          options: _cities,
          selected: _city,
          onSelected: (value) => setState(() => _city = value),
        ),
      ],
    );
  }
}

class _LogoPicker extends StatelessWidget {
  const _LogoPicker();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AppIconButton(
          icon: Icons.add_a_photo_outlined,
          size: 64,
          tooltip: 'Add logo',
        ),
        const SizedBox(width: AppSpacing.md),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add logo',
              style: AppTypography.bodyLg.copyWith(fontWeight: FontWeight.w600),
            ),
            Text(
              'Optional',
              style: AppTypography.bodySm.copyWith(
                color: context.palette.outline,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
