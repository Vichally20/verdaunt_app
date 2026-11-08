import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:verdaunt_app/core/theme/theme_controller.dart';

void main() {
  tearDown(Get.reset);

  test('defaults to following the device', () async {
    SharedPreferences.setMockInitialValues({});
    final controller = await ThemeController.load();
    expect(controller.mode.value, ThemeMode.system);
  });

  test('restores the saved choice', () async {
    SharedPreferences.setMockInitialValues({
      ThemeController.storageKey: 'dark',
    });
    final controller = await ThemeController.load();
    expect(controller.mode.value, ThemeMode.dark);
  });

  test('saves a new choice', () async {
    SharedPreferences.setMockInitialValues({});
    final controller = await ThemeController.load();
    controller.setMode(ThemeMode.light);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(ThemeController.storageKey), 'light');
    expect((await ThemeController.load()).mode.value, ThemeMode.light);
  });
}
