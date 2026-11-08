import 'package:get/get.dart';
import 'package:verdaunt_app/features/dashboard/data/dashboard_local_datasource.dart';
import 'package:verdaunt_app/features/dashboard/domain/dashboard.dart';
import 'package:verdaunt_app/features/dashboard/domain/quick_record_args.dart';

class DashboardController extends GetxController {
  DashboardController(DashboardLocalDatasource source) {
    dashboard = source.load();
    alerts = List<BankAlert>.of(dashboard.alerts).obs;
    activities = List<ActivityItem>.of(dashboard.activities).obs;
  }

  late final HomeDashboard dashboard;
  late final RxList<BankAlert> alerts;
  late final RxList<ActivityItem> activities;
  final balanceHidden = false.obs;
  final orderFilter = Rxn<OrderStatus>();

  String get alertLabel => alertLabelFor(alerts);

  int get salesToday => dashboard.salesToday;

  List<StoreOrder> get visibleOrders {
    final status = orderFilter.value;
    if (status == null) return dashboard.orders;
    return dashboard.orders.where((order) => order.status == status).toList();
  }

  int countFor(OrderStatus? status) {
    if (status == null) return dashboard.orders.length;
    return dashboard.orders.where((order) => order.status == status).length;
  }

  void toggleBalance() => balanceHidden.toggle();

  void matchAlert(String id) {
    alerts.removeWhere((alert) => alert.id == id);
  }

  void addRecord({
    required QuickRecordKind kind,
    required String title,
    required String detail,
    required int amount,
  }) {
    final name = title.trim().isEmpty ? 'Walk-in' : title.trim();
    final note = detail.trim().isEmpty ? 'Recorded' : detail.trim();
    activities.insert(
      0,
      ActivityItem(
        initials: _initials(name),
        name: name,
        source: _source(kind),
        detail: note,
        amount: amount,
        showPlus: true,
        timeLabel: 'Just now',
      ),
    );
  }

  String _source(QuickRecordKind kind) {
    return switch (kind) {
      QuickRecordKind.voice => 'Voice log',
      QuickRecordKind.snap => 'Receipt scan',
      QuickRecordKind.manual => 'Manual',
    };
  }

  String _initials(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'ME';
    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}
