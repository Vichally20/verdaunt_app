import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// App-wide light / dark choice. Follows the device until the merchant picks,
/// then remembers the pick across launches.
class ThemeController extends GetxController {
  ThemeController({ThemeMode initial = ThemeMode.system, this.prefs})
    : mode = initial.obs;

  static const storageKey = 'theme_mode';

  /// Null when storage is unavailable, e.g. in widget tests.
  final SharedPreferences? prefs;
  final Rx<ThemeMode> mode;

  /// Reads the saved choice before the first frame, so there is no flash.
  static Future<ThemeController> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(storageKey);
    final initial = ThemeMode.values.firstWhere(
      (value) => value.name == saved,
      orElse: () => ThemeMode.system,
    );
    return ThemeController(initial: initial, prefs: prefs);
  }

  void setMode(ThemeMode value) {
    mode.value = value;
    Get.changeThemeMode(value);
    prefs?.setString(storageKey, value.name);
  }
}
