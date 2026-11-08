import 'package:verdaunt_app/core/utilities/money.dart';

class BankAlert {
  const BankAlert({required this.id, required this.bank, required this.amount});

  final String id;
  final String bank;
  final int amount;
}

class LowStockItem {
  const LowStockItem({
    required this.name,
    required this.shortName,
    required this.left,
  });

  final String name;
  final String shortName;
  final int left;
}

class ActivityItem {
  const ActivityItem({
    required this.initials,
    required this.name,
    required this.source,
    required this.detail,
    required this.amount,
    required this.showPlus,
    required this.timeLabel,
  });

  final String initials;
  final String name;
  final String source;
  final String detail;
  final int amount;
  final bool showPlus;
  final String timeLabel;

  String get subtitle => '$source · $detail';

  String get amountLabel {
    final money = formatNaira(amount);
    return showPlus ? '+$money' : money;
  }
}

enum OrderStatus { pending, paid, ready, delivered }

class StoreOrder {
  const StoreOrder({
    required this.id,
    required this.customer,
    required this.initials,
    required this.item,
    required this.amount,
    required this.status,
    required this.timeLabel,
  });

  final String id;
  final String customer;
  final String initials;
  final String item;
  final int amount;
  final OrderStatus status;
  final String timeLabel;
}

class HomeDashboard {
  const HomeDashboard({
    required this.storeName,
    required this.ownerName,
    required this.profileInitials,
    required this.salesToday,
    required this.salesChangeLabel,
    required this.syncLabel,
    required this.monthVolume,
    required this.alerts,
    required this.lowStock,
    required this.packedCount,
    required this.processingCount,
    required this.activities,
    required this.orders,
  });

  final String storeName;
  final String ownerName;
  final String profileInitials;
  final int salesToday;
  final String salesChangeLabel;
  final String syncLabel;
  final int monthVolume;
  final List<BankAlert> alerts;
  final List<LowStockItem> lowStock;
  final int packedCount;
  final int processingCount;
  final List<ActivityItem> activities;
  final List<StoreOrder> orders;

  int get fulfillCount => packedCount + processingCount;
}

String alertLabelFor(List<BankAlert> alerts) {
  if (alerts.isEmpty) return 'All transfers matched';
  final noun = alerts.length == 1 ? 'transfer' : 'transfers';
  return '${alerts.length} $noun to match';
}

int alertTotal(List<BankAlert> alerts) {
  return alerts.fold<int>(0, (sum, alert) => sum + alert.amount);
}
