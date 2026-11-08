import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/onboarding_routes.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/onboarding/onboarding_demo.dart';
import 'package:verdaunt_app/features/onboarding/presentation/widgets/onboarding_kit.dart';
import 'package:verdaunt_app/shared/shared.dart';

class WhatsAppSetupPage extends StatefulWidget {
  const WhatsAppSetupPage({super.key});

  @override
  State<WhatsAppSetupPage> createState() => _WhatsAppSetupPageState();
}

class _WhatsAppSetupPageState extends State<WhatsAppSetupPage> {
  final _phone = TextEditingController(text: OnboardingDemo.phoneLocal);
  final _code = TextEditingController();
  bool _codeSent = false;
  int _resendIn = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _code.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _timer?.cancel();
    _phone.dispose();
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ready = _code.text.length == 6;

    return OnboardingScaffold(
      step: 2,
      title: 'Connect WhatsApp',
      subtitle: 'Where customers message you.',
      primaryLabel: _codeSent ? 'Verify' : 'Send code',
      onPrimary: _codeSent ? (ready ? _verify : null) : _sendCode,
      secondaryLabel: 'Skip for now',
      onSecondary: _next,
      children: [
        AppTextField(
          controller: _phone,
          large: true,
          keyboardType: TextInputType.phone,
          prefix: Padding(
            padding: const EdgeInsets.only(left: 20, right: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const ChannelBadge(channel: AppChannel.whatsapp, size: 14),
                const SizedBox(width: 8),
                Text(
                  '+234',
                  style: AppTypography.headlineMd.copyWith(
                    fontWeight: FontWeight.w400,
                    color: context.palette.outline,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_codeSent) ...[
          const SizedBox(height: AppSpacing.xl),
          const FieldCaption('Enter the 6-digit code'),
          OtpBoxes(controller: _code),
          const SizedBox(height: AppSpacing.md),
          Center(
            child: _resendIn > 0
                ? Text(
                    'Resend in 0:${_resendIn.toString().padLeft(2, '0')}',
                    style: AppTypography.bodyMd.copyWith(
                      color: context.palette.outline,
                    ),
                  )
                : AppTextLink(label: 'Resend code', onTap: _sendCode),
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
        const _Perks(),
      ],
    );
  }

  void _sendCode() {
    HapticFeedback.selectionClick();
    _timer?.cancel();
    setState(() {
      _codeSent = true;
      _resendIn = 42;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || _resendIn <= 0) {
        timer.cancel();
        return;
      }
      setState(() => _resendIn--);
    });
  }

  void _verify() {
    OnboardingProgress.whatsapp = true;
    _next();
  }

  void _next() {
    _timer?.cancel();
    Get.toNamed(OnboardingRoutes.payout);
  }
}

class _Perks extends StatelessWidget {
  const _Perks();

  @override
  Widget build(BuildContext context) {
    final perks = [
      (Icons.auto_awesome_outlined, 'Spots buyers ready to pay'),
      (Icons.receipt_long_outlined, 'Invoices in one tap'),
      (Icons.sync_alt_rounded, 'Matches bank alerts'),
    ];

    return Column(
      children: [
        for (final (icon, label) in perks)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.gutterSm),
            child: Row(
              children: [
                IconPebble(icon: icon, size: 36),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(child: Text(label, style: AppTypography.bodyMd)),
              ],
            ),
          ),
      ],
    );
  }
}
