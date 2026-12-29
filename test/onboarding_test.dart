import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/app_pages.dart';
import 'package:verdaunt_app/core/routes/modules/onboarding_routes.dart';
import 'package:verdaunt_app/shared/shared.dart';

import 'test_helpers.dart';

void main() {
  tearDown(Get.reset);

  test('welcome is the initial route', () {
    expect(AppPages.initial, OnboardingRoutes.welcome);
  });

  testWidgets('welcome shows the pitch and sign-in options', (tester) async {
    await pumpApp(tester);

    expect(find.text('VERDAUNT'), findsOneWidget);
    expect(find.text('All your commerce,\nin one place.'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Continue with Apple'), findsOneWidget);
    expect(find.byType(BrandBackdrop), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('wordmark shine sweeps, then idles between passes', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(tester.binding.hasScheduledFrame, isFalse);

    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.binding.hasScheduledFrame, isTrue);

    await tester.pumpAndSettle();
    expect(tester.binding.hasScheduledFrame, isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets('full setup reaches the dashboard', (tester) async {
    await pumpApp(tester);
    await tapText(tester, 'Continue with Google');

    expect(find.text('Your business'), findsOneWidget);
    expect(find.text('Step 1 of 3'.toUpperCase()), findsOneWidget);
    await tapText(tester, 'Beauty');
    await tapText(tester, 'Continue');

    expect(find.text('Connect WhatsApp'), findsOneWidget);
    await tapText(tester, 'Send code');
    expect(find.text('Enter the 6-digit code'), findsOneWidget);
    await tester.enterText(find.byType(TextField).last, '482913');
    await tester.pump();
    await tapText(tester, 'Verify');

    expect(find.text('Get paid'), findsOneWidget);
    expect(find.text('JOY OKON APPAREL'), findsOneWidget);
    await tapText(tester, 'Kuda');
    await tapText(tester, 'Link Kuda');

    expect(find.text("You're set, Joy"), findsOneWidget);
    expect(find.text('3 of 4 done'), findsOneWidget);
    await tapText(tester, 'Add');
    expect(find.text('New product'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextField, 'e.g. Corduroy Jacket'),
      'Silk Scarf',
    );
    await tester.enterText(find.widgetWithText(TextField, '0'), '9500');
    await tester.pumpAndSettle();
    await tapText(tester, 'Save product');
    expect(find.text('Product added'), findsOneWidget);
    await tapText(tester, 'Done');
    expect(find.text('4 of 4 done'), findsOneWidget);
    expect(find.text('100%'), findsOneWidget);

    await tapText(tester, 'Go to dashboard');
    expect(find.text("Joy's Apparel"), findsOneWidget);
  });

  testWidgets('skipping steps leaves them for later', (tester) async {
    await pumpApp(tester, const Size(390, 640));
    await tapText(tester, 'Continue with Apple');
    await tapText(tester, 'Continue');
    await tapText(tester, 'Skip for now');
    await tapText(tester, 'Skip for now');

    expect(find.text('1 of 4 done'), findsOneWidget);
    expect(find.text('Later'), findsNWidgets(2));
  });

  testWidgets('log in opens business setup', (tester) async {
    await pumpApp(tester);
    await tap(tester, find.textContaining('Log in'));

    expect(find.text('Welcome back'), findsOneWidget);
    await tester.enterText(find.byType(TextField).at(0), 'joy@store.com');
    await tester.enterText(find.byType(TextField).at(1), 'ledger');
    await tap(tester, find.widgetWithText(InkWell, 'Log in'));

    expect(find.text('Your business'), findsOneWidget);
  });
}
