import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:verdaunt_app/features/dashboard/presentation/pages/orders_page.dart';
import 'package:verdaunt_app/features/inbox/presentation/pages/inbox_page.dart';
import 'package:verdaunt_app/features/profile/presentation/profile_page.dart';
import 'package:verdaunt_app/shared/widgets/app_bottom_nav.dart';

/// Space a tab body leaves at the bottom so content clears the floating dock.
const double shellDockClearance = 120;

/// Hosts the four tab roots behind one floating dock.
class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initial = AppDestination.home});

  final AppDestination initial;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late AppDestination _current = widget.initial;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      extendBody: true,
      body: IndexedStack(
        index: _current.index,
        children: [
          DashboardPage(onOpenTab: _select),
          const InboxPage(),
          const OrdersPage(),
          const ProfilePage(),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        current: _current,
        showInboxDot: true,
        onSelected: _select,
      ),
    );
  }

  void _select(AppDestination destination) {
    if (destination == _current) return;
    setState(() => _current = destination);
  }
}
