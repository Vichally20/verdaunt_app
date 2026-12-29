/// Sample merchant shown through the onboarding previews.
abstract final class OnboardingDemo {
  static const businessName = "Joy's Luxury Apparel";
  static const ownerFirstName = 'Joy';
  static const phone = '+234 806 223 1940';
  static const phoneLocal = '806 223 1940';
  static const accountNumber = '8149028849';
  static const accountName = 'JOY OKON APPAREL';
}

/// Which setup steps the merchant finished, for the launch checklist.
abstract final class OnboardingProgress {
  static bool business = false;
  static bool whatsapp = false;
  static bool payout = false;
  static bool product = false;

  static void reset() {
    business = false;
    whatsapp = false;
    payout = false;
    product = false;
  }
}
