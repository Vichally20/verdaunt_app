import 'package:verdaunt_app/features/notifications/domain/dto/app_notification.dart';

class NotificationsLocalDataSource {
  List<AppNotification> load() {
    return const [
      AppNotification(
        id: 'n1',
        title: 'Payment received',
        body: 'Blessing Nwosu',
        timeLabel: '2m',
        section: 'Today',
        kind: NotificationKind.payment,
        amount: 48500,
      ),
      AppNotification(
        id: 'n2',
        title: 'Low stock',
        body: 'Blender · 1 left',
        timeLabel: '14m',
        section: 'Today',
        kind: NotificationKind.stock,
      ),
      AppNotification(
        id: 'n3',
        title: 'Buyer waiting',
        body: 'Tade Alabi',
        timeLabel: '42m',
        section: 'Today',
        kind: NotificationKind.chat,
      ),
      AppNotification(
        id: 'n4',
        title: 'Transfer matched',
        body: 'GTBank',
        timeLabel: '1h',
        section: 'Today',
        kind: NotificationKind.bank,
        amount: 125000,
        read: true,
      ),
      AppNotification(
        id: 'n5',
        title: 'Transfer to match',
        body: 'Kalu Obinna',
        timeLabel: 'Yesterday',
        section: 'Earlier',
        kind: NotificationKind.bank,
        amount: 20000,
        read: true,
      ),
      AppNotification(
        id: 'n6',
        title: 'Payout settled',
        body: 'OPay •••• 4920',
        timeLabel: 'Oct 24',
        section: 'Earlier',
        kind: NotificationKind.payout,
        amount: -482000,
        read: true,
      ),
    ];
  }
}
