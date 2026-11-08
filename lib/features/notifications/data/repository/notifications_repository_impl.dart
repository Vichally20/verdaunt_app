import 'package:verdaunt_app/features/notifications/data/datasources/notifications_local_datasource.dart';
import 'package:verdaunt_app/features/notifications/domain/dto/app_notification.dart';
import 'package:verdaunt_app/features/notifications/domain/repository/notifications_repository.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  NotificationsRepositoryImpl(this._datasource);

  final NotificationsLocalDataSource _datasource;

  @override
  List<AppNotification> loadNotifications() => _datasource.load();
}
