import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider para gestionar el tema de la aplicación (Light/Dark mode)
/// Persiste la preferencia del usuario usando SharedPreferences
class ThemeProvider extends ChangeNotifier {
  static const String _themeModeKey = '__theme_mode__';
  ThemeMode _themeMode = ThemeMode.light;
  bool _isInitialized = false;

  /// Obtiene el modo de tema actual
  ThemeMode get themeMode => _themeMode;

  /// Indica si está en modo oscuro
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  /// Indica si el provider ha sido inicializado (carga de preferencias)
  bool get isInitialized => _isInitialized;

  /// Inicializa el provider cargando la preferencia guardada
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      final savedThemeMode = prefs.getString(_themeModeKey);

      if (savedThemeMode != null) {
        _themeMode =
            savedThemeMode == 'dark' ? ThemeMode.dark : ThemeMode.light;
      }
    } catch (e) {
      // Si falla la carga, se mantiene el tema por defecto (light)
      debugPrint('Error al cargar preferencia de tema: $e');
    }

    _isInitialized = true;
    notifyListeners();
  }

  /// Alterna entre modo claro y oscuro
  Future<void> toggleTheme() async {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    // Guardar preferencia
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
          _themeModeKey, _themeMode == ThemeMode.dark ? 'dark' : 'light');
    } catch (e) {
      debugPrint('Error al guardar preferencia de tema: $e');
    }
  }

  /// Establece un modo de tema específico
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;

    _themeMode = mode;
    notifyListeners();

    // Guardar preferencia
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
          _themeModeKey, mode == ThemeMode.dark ? 'dark' : 'light');
    } catch (e) {
      debugPrint('Error al guardar preferencia de tema: $e');
    }
  }

  /// Resetea al tema por defecto (light)
  Future<void> reset() async {
    _themeMode = ThemeMode.light;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_themeModeKey);
    } catch (e) {
      debugPrint('Error al resetear preferencia de tema: $e');
    }
  }
}
