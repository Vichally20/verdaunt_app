import 'package:get/get.dart';
import 'package:verdaunt_app/features/notifications/data/datasources/notifications_local_datasource.dart';
import 'package:verdaunt_app/features/notifications/data/repository/notifications_repository_impl.dart';
import 'package:verdaunt_app/features/notifications/domain/repository/notifications_repository.dart';
import 'package:verdaunt_app/features/notifications/presentation/controller/notifications_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Global notification dependencies so badge status and notifications are always active across tabs
    Get.lazyPut<NotificationsLocalDataSource>(
      () => NotificationsLocalDataSource(),
      fenix: true,
    );
    Get.lazyPut<NotificationsRepository>(
      () =>
          NotificationsRepositoryImpl(Get.find<NotificationsLocalDataSource>()),
      fenix: true,
    );
    Get.lazyPut<NotificationsController>(
      () => NotificationsController(Get.find<NotificationsRepository>()),
      fenix: true,
    );
  }
}
