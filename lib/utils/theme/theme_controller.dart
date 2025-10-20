import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  static ThemeController get instance => Get.find();

  final _storage = GetStorage();
  final _themeKey = 'isDarkMode';

  bool get isDarkMode => _storage.read(_themeKey) ?? false;

  void toggleTheme() {
    final newTheme = !isDarkMode;
    _storage.write(_themeKey, newTheme);
    Get.changeThemeMode(newTheme ? ThemeMode.dark : ThemeMode.light);
  }

  ThemeMode getThemeMode() {
    return isDarkMode ? ThemeMode.dark : ThemeMode.light;
  }
}