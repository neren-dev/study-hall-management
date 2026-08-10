import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Async provider that persists and exposes app ThemeMode using SharedPreferences.
final uiThemeAsyncProvider = AsyncNotifierProvider(UiThemeNotifier.new);

class UiThemeNotifier extends AsyncNotifier<ThemeMode> {
  /// Uses async version to avoid blocking UI during initialization.
  late SharedPreferencesAsync _sharedPrefs;
  static const _currentThemeModeKey = "currentThemeModeKey";

  /// Initializes SharedPreferences and loads persisted theme on startup.
  @override
  Future<ThemeMode> build() async {
    _sharedPrefs = SharedPreferencesAsync();
    return await getCurrentThemeMode();
  }

  ThemeMode themeModeFromString(String mode) {
    /// Safely maps stored string to ThemeMode.
    /// Falls back to system if value is invalid (e.g., enum rename, corrupted prefs, downgrade).
    return ThemeMode.values.firstWhere(
      (m) => m.name == mode,
      orElse: () => ThemeMode.system,
    );
  }

  /// Reads persisted theme; defaults to system if not set.
  Future<ThemeMode> getCurrentThemeMode() async {
    final mode =
        await _sharedPrefs.getString(_currentThemeModeKey) ??
        ThemeMode.system.name;
    return themeModeFromString(mode);
  }

  /// Persists new theme and updates state to trigger UI rebuild.
  Future<void> switchThemeMode(ThemeMode mode) async {
    await _sharedPrefs.setString(_currentThemeModeKey, mode.name);

    /// Immediately updates UI without waiting for rebuild cycle.
    state = AsyncData(mode);
  }
}
