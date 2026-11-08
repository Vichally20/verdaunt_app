import 'package:get/get.dart';
import 'package:verdaunt_app/core/shell/main_shell.dart';
import 'package:verdaunt_app/core/shell/shell_binding.dart';
import 'package:verdaunt_app/shared/widgets/app_bottom_nav.dart';

class ProfileRoutes {
  static const profile = '/profile';

  static final pages = <GetPage>[
    GetPage(
      name: profile,
      page: () => const MainShell(initial: AppDestination.profile),
      binding: ShellBinding(),
    ),
  ];
}
