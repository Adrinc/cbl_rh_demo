import 'package:flutter/foundation.dart';
import '../helpers/constants.dart';

/// Provider para gestionar la navegación entre páginas
/// Mantiene el estado de la ruta actual para sincronizar la UI (sidebar, navbar)
class NavigationProvider extends ChangeNotifier {
  String _currentRoute = Routes.dashboard;

  /// Obtiene la ruta actual
  String get currentRoute => _currentRoute;

  /// Cambia la ruta actual y notifica a los listeners
  void setCurrentRoute(String route) {
    if (_currentRoute != route) {
      _currentRoute = route;
      notifyListeners();
    }
  }

  /// Verifica si una ruta está activa (para resaltar en sidebar/navbar)
  bool isRouteActive(String route) {
    return _currentRoute == route;
  }

  /// Resetea a la ruta por defecto (dashboard)
  void reset() {
    _currentRoute = Routes.dashboard;
    notifyListeners();
  }
}
