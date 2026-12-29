import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/dashboard_routes.dart';
import 'package:verdaunt_app/core/routes/modules/inbox_routes.dart';
import 'package:verdaunt_app/core/routes/modules/notification_routes.dart';
import 'package:verdaunt_app/core/routes/modules/onboarding_routes.dart';
import 'package:verdaunt_app/core/routes/modules/product_routes.dart';
import 'package:verdaunt_app/core/routes/modules/profile_routes.dart';

class AppPages {
  static const initial = OnboardingRoutes.welcome;

  static final pages = <GetPage>[
    ...OnboardingRoutes.pages,
    ...DashboardRoutes.pages,
    ...InboxRoutes.pages,
    ...NotificationRoutes.pages,
    ...ProfileRoutes.pages,
    ...ProductRoutes.pages,
  ];
}
