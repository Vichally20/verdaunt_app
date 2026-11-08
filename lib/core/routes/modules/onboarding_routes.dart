import 'package:get/get.dart';
import 'package:verdaunt_app/features/onboarding/presentation/pages/business_profile_page.dart';
import 'package:verdaunt_app/features/onboarding/presentation/pages/login_page.dart';
import 'package:verdaunt_app/features/onboarding/presentation/pages/payout_page.dart';
import 'package:verdaunt_app/features/onboarding/presentation/pages/ready_page.dart';
import 'package:verdaunt_app/features/onboarding/presentation/pages/welcome_page.dart';
import 'package:verdaunt_app/features/onboarding/presentation/pages/whatsapp_setup_page.dart';

class OnboardingRoutes {
  static const welcome = '/onboarding/welcome';
  static const login = '/onboarding/login';
  static const business = '/onboarding/business';
  static const whatsapp = '/onboarding/whatsapp';
  static const payout = '/onboarding/payout';
  static const ready = '/onboarding/ready';

  static final pages = <GetPage>[
    GetPage(name: welcome, page: () => const WelcomePage()),
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(name: business, page: () => const BusinessProfilePage()),
    GetPage(name: whatsapp, page: () => const WhatsAppSetupPage()),
    GetPage(name: payout, page: () => const PayoutPage()),
    GetPage(name: ready, page: () => const ReadyPage()),
  ];
}
