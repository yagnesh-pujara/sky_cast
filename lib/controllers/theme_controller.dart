import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../constants/app_constants.dart';

final themeControllerProvider = StateNotifierProvider<ThemeController, ThemeMode>((ref) {
  return ThemeController();
});

class ThemeController extends StateNotifier<ThemeMode> {
  ThemeController() : super(ThemeMode.system) {
    _loadTheme();
  }

  static const String _themeKey = 'theme_mode';

  void _loadTheme() {
    final box = Hive.box(AppConstants.weatherBox);
    final themeIndex = box.get(_themeKey, defaultValue: ThemeMode.system.index);
    state = ThemeMode.values[themeIndex];
  }

  void toggleTheme() {
    state = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    _saveTheme();
  }

  void setThemeMode(ThemeMode mode) {
    state = mode;
    _saveTheme();
  }

  void _saveTheme() {
    final box = Hive.box(AppConstants.weatherBox);
    box.put(_themeKey, state.index);
  }
}
