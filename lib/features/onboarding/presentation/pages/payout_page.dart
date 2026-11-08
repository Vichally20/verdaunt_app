import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/onboarding_routes.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/onboarding/onboarding_demo.dart';
import 'package:verdaunt_app/features/onboarding/presentation/widgets/onboarding_kit.dart';
import 'package:verdaunt_app/shared/shared.dart';

class PayoutPage extends StatefulWidget {
  const PayoutPage({super.key});

  @override
  State<PayoutPage> createState() => _PayoutPageState();
}

class _PayoutPageState extends State<PayoutPage> {
  static const _providers = [
    (name: 'OPay', note: 'Instant', icon: Icons.bolt_rounded),
    (name: 'Moniepoint', note: 'POS ready', icon: Icons.point_of_sale_rounded),
    (name: 'GTBank', note: 'Direct', icon: Icons.account_balance_outlined),
    (name: 'Kuda', note: 'No fees', icon: Icons.savings_outlined),
  ];

  final _account = TextEditingController(text: OnboardingDemo.accountNumber);
  String _provider = _providers.first.name;

  @override
  void initState() {
    super.initState();
    _account.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _account.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resolved = _account.text.length == 10;

    return OnboardingScaffold(
      step: 3,
      title: 'Get paid',
      subtitle: 'Where your payouts land. 0% fees.',
      primaryLabel: 'Link $_provider',
      onPrimary: resolved ? _link : null,
      secondaryLabel: 'Skip for now',
      onSecondary: _next,
      children: [
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: AppSpacing.gutterSm,
          crossAxisSpacing: AppSpacing.gutterSm,
          childAspectRatio: 1.35,
          children: [
            for (final p in _providers)
              SelectCard(
                title: p.name,
                subtitle: p.note,
                icon: p.icon,
                selected: p.name == _provider,
                onTap: () => setState(() => _provider = p.name),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        AppTextField(
          label: 'Account number',
          hint: '0000000000',
          controller: _account,
          large: true,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
        ),
        const SizedBox(height: AppSpacing.gutterSm),
        AnimatedOpacity(
          duration: const Duration(milliseconds: 200),
          opacity: resolved ? 1 : 0,
          child: const Padding(
            padding: EdgeInsets.only(left: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: StatusChip(
                label: OnboardingDemo.accountName,
                tone: ChipTone.positive,
                icon: Icons.verified_rounded,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _link() {
    OnboardingProgress.payout = true;
    _next();
  }

  void _next() => Get.toNamed(OnboardingRoutes.ready);
}
