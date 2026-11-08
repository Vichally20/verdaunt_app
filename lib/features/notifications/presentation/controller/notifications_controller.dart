import 'package:get/get.dart';
import 'package:verdaunt_app/features/notifications/domain/dto/app_notification.dart';
import 'package:verdaunt_app/features/notifications/domain/repository/notifications_repository.dart';

enum NotificationFilter { all, payments, stock, chats }

class NotificationsController extends GetxController {
  NotificationsController(this._repository) {
    items = List<AppNotification>.of(_repository.loadNotifications()).obs;
  }

  final NotificationsRepository _repository;

  late final RxList<AppNotification> items;
  final filter = NotificationFilter.all.obs;

  int get unreadCount => items.where((item) => !item.read).length;

  bool get hasUnread => unreadCount > 0;

  List<AppNotification> get visible {
    return items.where((item) => _matches(item, filter.value)).toList();
  }

  int countFor(NotificationFilter value) {
    return items.where((item) => _matches(item, value)).length;
  }

  void markRead(String id) {
    final index = items.indexWhere((item) => item.id == id);
    if (index == -1) return;
    items[index] = items[index].copyWith(read: true);
  }

  void markAllRead() {
    for (var i = 0; i < items.length; i++) {
      items[i] = items[i].copyWith(read: true);
    }
  }

  bool _matches(AppNotification item, NotificationFilter value) {
    return switch (value) {
      NotificationFilter.all => true,
      NotificationFilter.payments => const [
        NotificationKind.payment,
        NotificationKind.bank,
        NotificationKind.payout,
      ].contains(item.kind),
      NotificationFilter.stock => item.kind == NotificationKind.stock,
      NotificationFilter.chats => item.kind == NotificationKind.chat,
    };
  }
}
