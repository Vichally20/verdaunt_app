import 'package:get/get.dart';
import 'package:verdaunt_app/features/notifications/presentation/pages/notifications_page.dart';

class NotificationRoutes {
  static const notifications = '/notifications';

  static final pages = <GetPage>[
    GetPage(name: notifications, page: () => const NotificationsPage()),
  ];
}
