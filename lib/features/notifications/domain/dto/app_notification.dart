enum NotificationKind { payment, stock, chat, bank, payout }

class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.timeLabel,
    required this.section,
    this.kind = NotificationKind.payment,
    this.amount,
    this.read = false,
  });

  final String id;
  final String title;
  final String body;
  final String timeLabel;

  /// Day group heading, e.g. "Today".
  final String section;
  final NotificationKind kind;

  /// Signed naira amount for money events, shown on the right.
  final int? amount;
  final bool read;

  AppNotification copyWith({bool? read}) {
    return AppNotification(
      id: id,
      title: title,
      body: body,
      timeLabel: timeLabel,
      section: section,
      kind: kind,
      amount: amount,
      read: read ?? this.read,
    );
  }
}
