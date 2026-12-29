import 'package:get/get.dart';
import 'package:verdaunt_app/core/shell/main_shell.dart';
import 'package:verdaunt_app/core/shell/shell_binding.dart';
import 'package:verdaunt_app/features/dashboard/presentation/pages/invoice_page.dart';
import 'package:verdaunt_app/features/dashboard/presentation/pages/ledger_page.dart';
import 'package:verdaunt_app/features/dashboard/presentation/pages/low_stock_page.dart';
import 'package:verdaunt_app/features/dashboard/presentation/pages/quick_record_page.dart';
import 'package:verdaunt_app/features/dashboard/presentation/pages/receipt_page.dart';
import 'package:verdaunt_app/features/dashboard/presentation/pages/reconcile_page.dart';
import 'package:verdaunt_app/shared/widgets/app_bottom_nav.dart';

class DashboardRoutes {
  static const home = '/home';
  static const orders = '/orders';
  static const reconcile = '/dashboard/reconcile';
  static const ledger = '/dashboard/ledger';
  static const lowStock = '/dashboard/low-stock';
  static const record = '/dashboard/record';

  /// Argument: a `Receipt`.
  static const receipt = '/dashboard/receipt';

  /// Argument: an `Invoice`.
  static const invoice = '/dashboard/invoice';

  static final pages = <GetPage>[
    GetPage(
      name: home,
      page: () => const MainShell(initial: AppDestination.home),
      binding: ShellBinding(),
    ),
    GetPage(
      name: orders,
      page: () => const MainShell(initial: AppDestination.orders),
      binding: ShellBinding(),
    ),
    GetPage(name: reconcile, page: () => const ReconcilePage()),
    GetPage(name: ledger, page: () => const LedgerPage()),
    GetPage(name: lowStock, page: () => const LowStockPage()),
    GetPage(name: record, page: () => const QuickRecordPage()),
    GetPage(name: receipt, page: () => const ReceiptPage()),
    GetPage(name: invoice, page: () => const InvoicePage()),
  ];
}
