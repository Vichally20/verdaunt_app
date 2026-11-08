import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/shared/shared.dart';

import 'test_helpers.dart';

void main() {
  tearDown(Get.reset);

  group('dashboard', () {
    testWidgets('shows sales, actions and activity', (tester) async {
      await pumpDashboard(tester);

      expect(find.text("Joy's Apparel"), findsOneWidget);
      expect(find.textContaining('184,500'), findsOneWidget);
      expect(find.text('+18%'), findsOneWidget);
      expect(find.text('2 transfers to match'), findsOneWidget);
      expect(find.text('New sale'), findsOneWidget);
      expect(find.text('Blessing Nwosu'), findsOneWidget);
    });

    testWidgets('matching a transfer updates the strip', (tester) async {
      await pumpDashboard(tester);
      await tapText(tester, '2 transfers to match');

      expect(find.text('GTBank'), findsOneWidget);
      await tapText(tester, 'Match');
      expect(find.text('GTBank'), findsNothing);
      expect(find.text('1 transfer to match'), findsOneWidget);
    });

    testWidgets('keypad records a sale', (tester) async {
      await pumpDashboard(tester);
      await tapText(tester, 'New sale');

      await tester.enterText(find.byType(TextField), 'Adaeze Cole');
      for (final key in ['5', '000']) {
        await tester.tap(find.text(key));
      }
      await tester.pump();
      await tapText(tester, 'Save');

      expect(find.text('Adaeze Cole'), findsOneWidget);
      expect(find.text('+₦5,000'), findsOneWidget);
    });

    testWidgets('bell opens notifications', (tester) async {
      await pumpDashboard(tester);
      await tap(tester, find.byTooltip('Notifications'));

      expect(find.text('Payment received'), findsOneWidget);
      expect(find.text('TODAY'), findsOneWidget);
      await tapText(tester, 'Stock');
      expect(find.text('Low stock'), findsOneWidget);
      expect(find.text('Payment received'), findsNothing);
    });
  });

  group('tabs', () {
    testWidgets('inbox filters and opens a chat', (tester) async {
      await pumpDashboard(tester);
      await tapText(tester, 'Inbox');

      expect(find.text('Search chats'), findsOneWidget);
      expect(find.text("Chioma's Closet"), findsOneWidget);
      await tap(tester, find.text('Instagram').first);
      expect(find.text('Blessing Nwosu'), findsNothing);
      await tap(tester, find.text('All').first);

      await tapText(tester, 'Ok send your account details');
      expect(find.text('Send account'), findsOneWidget);
      await tapText(tester, 'Send account');
      expect(find.text('Send account'), findsNothing);
      expect(find.textContaining('0123456789'), findsOneWidget);
    });

    testWidgets('chat opens the customer profile', (tester) async {
      await pumpDashboard(tester);
      await tapText(tester, 'Inbox');
      await tapText(tester, 'Blessing Nwosu');
      await tap(tester, find.byTooltip('Customer'));

      expect(find.text('Gold customer'), findsOneWidget);
      expect(find.text('Lekki Phase 1, Lagos'), findsOneWidget);
    });

    testWidgets('orders filter by status', (tester) async {
      await pumpDashboard(tester);
      await tapText(tester, 'Orders');

      expect(find.text('Tunde Bakare'), findsOneWidget);
      await tap(tester, find.text('Delivered').first);
      expect(find.text('Tunde Bakare'), findsNothing);
      expect(find.text('Emeka Okafor'), findsOneWidget);
    });

    testWidgets('profile toggles and signs out', (tester) async {
      await pumpDashboard(tester);
      await tapText(tester, 'Profile');

      expect(find.text('Tag buyer intent'), findsOneWidget);
      await tapText(tester, 'Sign out');
      expect(find.text('VERDAUNT'), findsOneWidget);
    });

    testWidgets('appearance switches to dark mode', (tester) async {
      await pumpDashboard(tester);
      await tapText(tester, 'Profile');
      await tapText(tester, 'Dark');

      final context = tester.element(find.byType(AppBottomNav));
      expect(Theme.of(context).brightness, Brightness.dark);
      expect(context.palette, AppPalette.dark);

      await tapText(tester, 'Light');
      expect(
        Theme.of(tester.element(find.byType(AppBottomNav))).brightness,
        Brightness.light,
      );
    });
  });
}
