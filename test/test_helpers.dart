import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdaunt_app/main.dart';

Future<void> pumpApp(
  WidgetTester tester, [
  Size size = const Size(390, 844),
]) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(const VerdauntApp());
  await tester.pumpAndSettle();
}

/// Starts at the dashboard by skipping onboarding.
Future<void> pumpDashboard(WidgetTester tester) async {
  await pumpApp(tester);
  await tapText(tester, 'Skip');
}

Future<void> tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> tapText(WidgetTester tester, String text) {
  return tap(tester, find.text(text).first);
}
