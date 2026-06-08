import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show ThemeMode;
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jogjasplorasi/core/theme/app_theme.dart';

class AppThemeController extends GetxController {
  AppThemeController(this._prefs);

  static const storageKey = 'jogjasplorasi_theme_mode';

  final SharedPreferences _prefs;

  final Rx<ThemeMode> themeMode = ThemeMode.dark.obs;
  final RxBool isDarkMode = true.obs;
  final RxBool useSystemTheme = false.obs;
  final RxString selectedThemeName = ThemeMode.dark.name.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadTheme();
  }

  Future<void> loadTheme() async {
    try {
      final value = _prefs.getString(storageKey);
      _applyThemeMode(_themeModeFromStorage(value));
      clearError();
    } catch (_) {
      errorMessage.value = 'Gagal memuat preferensi tema.';
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _applyThemeMode(mode);
    await saveTheme();
  }

  Future<void> toggleDarkMode() async {
    await setThemeMode(
      themeMode.value == ThemeMode.light ? ThemeMode.dark : ThemeMode.light,
    );
  }

  Future<void> setUseSystemTheme(bool value) async {
    await setThemeMode(
      value
          ? ThemeMode.system
          : isDarkMode.value
              ? ThemeMode.dark
              : ThemeMode.light,
    );
  }

  Future<void> saveTheme() async {
    try {
      await _prefs.setString(storageKey, themeMode.value.name);
      clearError();
    } catch (_) {
      errorMessage.value = 'Gagal menyimpan preferensi tema.';
    }
  }

  void clearError() {
    errorMessage.value = '';
  }

  CupertinoThemeData themeForPlatform(Brightness platformBrightness) {
    return AppTheme.theme(
      brightness: effectiveBrightness(platformBrightness),
    );
  }

  Brightness effectiveBrightness(Brightness platformBrightness) {
    return switch (themeMode.value) {
      ThemeMode.light => Brightness.light,
      ThemeMode.dark => Brightness.dark,
      ThemeMode.system => platformBrightness,
    };
  }

  void _applyThemeMode(ThemeMode mode) {
    themeMode.value = mode;
    useSystemTheme.value = mode == ThemeMode.system;
    isDarkMode.value = mode == ThemeMode.dark;
    selectedThemeName.value = mode.name;
  }

  ThemeMode _themeModeFromStorage(String? value) {
    return switch (value) {
      'light' => ThemeMode.light,
      'system' => ThemeMode.system,
      _ => ThemeMode.dark,
    };
  }
}
