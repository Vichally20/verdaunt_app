import 'package:get/get.dart';
import 'package:verdaunt_app/features/dashboard/data/dashboard_local_datasource.dart';
import 'package:verdaunt_app/features/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:verdaunt_app/features/inbox/presentation/controllers/inbox_controller.dart';
import 'package:verdaunt_app/features/profile/presentation/profile_controller.dart';

/// Controllers for the four tab roots. Kept alive across tab switches.
class ShellBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => DashboardController(DashboardLocalDatasource()),
      fenix: true,
    );
    Get.lazyPut(InboxController.new, fenix: true);
    Get.lazyPut(ProfileController.new, fenix: true);
  }
}
