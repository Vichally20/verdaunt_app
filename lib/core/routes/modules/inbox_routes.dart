import 'package:get/get.dart';
import 'package:verdaunt_app/core/shell/main_shell.dart';
import 'package:verdaunt_app/core/shell/shell_binding.dart';
import 'package:verdaunt_app/features/inbox/presentation/controllers/chat_controller.dart';
import 'package:verdaunt_app/features/inbox/presentation/pages/chat_page.dart';
import 'package:verdaunt_app/features/inbox/presentation/pages/customer_page.dart';
import 'package:verdaunt_app/shared/widgets/app_bottom_nav.dart';

class InboxRoutes {
  static const inbox = '/inbox';
  static const chat = '/inbox/chat';
  static const customer = '/inbox/customer';

  static final pages = <GetPage>[
    GetPage(
      name: inbox,
      page: () => const MainShell(initial: AppDestination.inbox),
      binding: ShellBinding(),
    ),
    GetPage(
      name: chat,
      page: () => const ChatPage(),
      binding: BindingsBuilder(() => Get.lazyPut(ChatController.new)),
    ),
    GetPage(name: customer, page: () => const CustomerPage()),
  ];
}
