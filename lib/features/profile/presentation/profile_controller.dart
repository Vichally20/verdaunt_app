import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/onboarding_routes.dart';
import 'package:verdaunt_app/features/onboarding/onboarding_demo.dart';

class ProfileController extends GetxController {
  final storeName = "Joy's Apparel";
  final ownerName = 'Joy Okon';
  final initials = 'JA';
  final email = 'joy@joysapparel.ng';
  final phone = OnboardingDemo.phone;
  final payoutLabel = 'OPay •••• 4920';
  final creditAvailable = 250000;

  final intentTagging = true.obs;
  final replyAlerts = true.obs;
  final autoLogging = true.obs;

  void signOut() => Get.offAllNamed(OnboardingRoutes.welcome);
}
