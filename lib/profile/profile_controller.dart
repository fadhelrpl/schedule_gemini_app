import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lite_storage/lite_storage.dart';

class ProfileController extends GetxController {
  final Rx<ThemeMode> themeMode = ThemeMode.system.obs;
  final RxString username = "Guest".obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    _loadSettings();
  }

  void _loadSettings() {
    final String? mode = LiteStorage.read('theme_mode');
    if (mode == 'dark') {
      themeMode.value = ThemeMode.dark;
    } else if (mode == 'light') {
      themeMode.value = ThemeMode.light;
    } else {
      themeMode.value = ThemeMode.system;
    }

    final String? user = LiteStorage.read('username');
    if (user != null) username.value = user;
  }

  void toggleTheme() {
    if (themeMode.value == ThemeMode.dark) {
      setThemeMode(ThemeMode.light);
    } else {
      setThemeMode(ThemeMode.dark);
    }
  }

  void setThemeMode(ThemeMode mode) {
    themeMode.value = mode;
    Get.changeThemeMode(mode);
    LiteStorage.write('theme_mode', mode == ThemeMode.dark ? 'dark' : 'light');
  }

  void logout() {
    LiteStorage.write('is_logged_in', false);
    Get.offAllNamed('/login');
  }
}
