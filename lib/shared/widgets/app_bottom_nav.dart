import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

import 'app_card.dart';

enum AppDestination { home, inbox, orders, profile }

/// Floating graphite dock, lifted off the bottom edge.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.current,
    required this.onSelected,
    this.showInboxDot = false,
  });

  final AppDestination current;
  final ValueChanged<AppDestination> onSelected;
  final bool showInboxDot;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.margin),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: AppRadius.borderFull,
            boxShadow: AppShadows.floating,
          ),
          child: Material(
            color: context.palette.dock,
            shape: const StadiumBorder(),
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Row(
                children: [
                  for (final destination in AppDestination.values)
                    Expanded(
                      child: _NavItem(
                        destination: destination,
                        selected: destination == current,
                        showDot:
                            destination == AppDestination.inbox && showInboxDot,
                        onTap: () => onSelected(destination),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.destination,
    required this.selected,
    required this.showDot,
    required this.onTap,
  });

  final AppDestination destination;
  final bool selected;
  final bool showDot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? context.palette.onDockSelected
        : context.palette.onDock;

    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 52,
          decoration: BoxDecoration(
            color: selected ? context.palette.dockSelected : Colors.transparent,
            borderRadius: AppRadius.borderFull,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(_icon(destination, selected), size: 20, color: color),
                  if (showDot)
                    Positioned(
                      top: -1,
                      right: -3,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: context.palette.expense,
                          shape: BoxShape.circle,
                        ),
                        child: const SizedBox(width: 7, height: 7),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                _label(destination),
                style: AppTypography.labelSm.copyWith(
                  color: color,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

IconData _icon(AppDestination destination, bool selected) {
  return switch (destination) {
    AppDestination.home => selected ? Icons.home_rounded : Icons.home_outlined,
    AppDestination.inbox =>
      selected ? Icons.chat_bubble_rounded : Icons.chat_bubble_outline_rounded,
    AppDestination.orders =>
      selected ? Icons.shopping_bag_rounded : Icons.shopping_bag_outlined,
    AppDestination.profile =>
      selected ? Icons.person_rounded : Icons.person_outline_rounded,
  };
}

String _label(AppDestination destination) {
  return switch (destination) {
    AppDestination.home => 'Home',
    AppDestination.inbox => 'Inbox',
    AppDestination.orders => 'Orders',
    AppDestination.profile => 'Profile',
  };
}
