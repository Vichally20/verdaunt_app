import 'package:verdaunt_app/features/dashboard/domain/dashboard.dart';

class DashboardLocalDatasource {
  HomeDashboard load() {
    return const HomeDashboard(
      storeName: "Joy's Apparel",
      ownerName: 'Joy Okon',
      profileInitials: 'JA',
      salesToday: 184500,
      salesChangeLabel: '+18%',
      syncLabel: 'Synced 4m ago',
      monthVolume: 506500,
      packedCount: 6,
      processingCount: 8,
      alerts: [
        BankAlert(id: 'gtb', bank: 'GTBank', amount: 20000),
        BankAlert(id: 'monie', bank: 'Moniepoint', amount: 12000),
      ],
      lowStock: [
        LowStockItem(name: '2-in-1 Blender', shortName: 'Blender', left: 2),
        LowStockItem(name: 'Silk Dress', shortName: 'Dress', left: 1),
      ],
      activities: [
        ActivityItem(
          initials: 'BN',
          name: 'Blessing Nwosu',
          source: 'Voice log',
          detail: 'GTBank',
          amount: 48500,
          showPlus: true,
          timeLabel: '9m ago',
        ),
        ActivityItem(
          initials: 'CF',
          name: 'Chioma Fashion',
          source: 'Manual',
          detail: 'Silk Dress',
          amount: 15000,
          showPlus: true,
          timeLabel: '32m ago',
        ),
        ActivityItem(
          initials: 'DA',
          name: 'Damilola Adeleke',
          source: 'GTBank',
          detail: 'Scented candles',
          amount: 39500,
          showPlus: true,
          timeLabel: '2h ago',
        ),
      ],
      orders: [
        StoreOrder(
          id: 'VR-8495',
          customer: 'Tunde Bakare',
          initials: 'TB',
          item: '2× Corduroy Jacket',
          amount: 70000,
          status: OrderStatus.pending,
          timeLabel: '8m ago',
        ),
        StoreOrder(
          id: 'VR-8494',
          customer: 'Chioma Okonjo',
          initials: 'CO',
          item: 'Silk Maxi Dress',
          amount: 31500,
          status: OrderStatus.pending,
          timeLabel: '42m ago',
        ),
        StoreOrder(
          id: 'VR-8492',
          customer: 'Blessing Nwosu',
          initials: 'BN',
          item: 'Power Blender 800W',
          amount: 48500,
          status: OrderStatus.paid,
          timeLabel: '2:14 PM',
        ),
        StoreOrder(
          id: 'VR-8489',
          customer: 'Damilola Adeleke',
          initials: 'DA',
          item: '3× Scented Candle',
          amount: 39500,
          status: OrderStatus.ready,
          timeLabel: '11:30 AM',
        ),
        StoreOrder(
          id: 'VR-8480',
          customer: 'Emeka Okafor',
          initials: 'EO',
          item: 'Steel Kettle',
          amount: 22000,
          status: OrderStatus.delivered,
          timeLabel: 'Yesterday',
        ),
      ],
    );
  }
}
