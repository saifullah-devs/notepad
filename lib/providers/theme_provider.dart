import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// The storage provider (overridden in main.dart)
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});

class ThemeState {
  final bool isDarkMode;
  ThemeState({this.isDarkMode = false});
}

class ThemeNotifier extends Notifier<ThemeState> {
  static const _themeKey = 'isDarkMode';

  @override
  ThemeState build() {
    // Reads initial value from SharedPreferences immediately on startup
    final prefs = ref.watch(sharedPreferencesProvider);
    final isDark = prefs.getBool(_themeKey) ?? false;
    return ThemeState(isDarkMode: isDark);
  }

  void setTheme(bool isDark) async {
    state = ThemeState(isDarkMode: isDark);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setBool(_themeKey, isDark);
  }
}

final themeProvider = NotifierProvider<ThemeNotifier, ThemeState>(
  () => ThemeNotifier(),
);
