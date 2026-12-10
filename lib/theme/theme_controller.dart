
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends ChangeNotifier {
  final SharedPreferencesAsync _preferences =
      SharedPreferencesAsync();

  static const String _themeKey = 'dark_mode';

  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  // Recupera la preferencia guardada.
  Future<void> load() async {
    final savedTheme =
        await _preferences.getBool(_themeKey) ?? false;

    _themeMode = savedTheme
        ? ThemeMode.dark
        : ThemeMode.light;
  }

  // Cambia y guarda el tema.
  Future<void> setDarkMode(bool enabled) async {
    _themeMode = enabled
        ? ThemeMode.dark
        : ThemeMode.light;

    notifyListeners();

    await _preferences.setBool(_themeKey, enabled);
  }
}
