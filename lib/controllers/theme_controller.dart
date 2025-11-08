import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  final _isDarkMode = false.obs;

  final _prefsKey = 'isDarkMode';

  ThemeMode get theme => _isDarkMode.value ? ThemeMode.dark : ThemeMode.light;

  bool get isDarkMode => _isDarkMode.value;

  @override
  void onInit() {
    super.onInit();
    _loadTheme();
  }

  // load the saved theme from storage
  void _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode.value = prefs.getBool(_prefsKey) ?? false;
  }

  // toggle the theme and save the new preference
  void toggleTheme() async {
    _isDarkMode.value = !_isDarkMode.value;
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_prefsKey, _isDarkMode.value);
  }
}