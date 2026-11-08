import 'package:verdaunt_app/features/notifications/domain/dto/app_notification.dart';

abstract class NotificationsRepository {
  List<AppNotification> loadNotifications();
}
