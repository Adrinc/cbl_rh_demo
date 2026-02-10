import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../data/mock_data.dart';

/// Provider para gestionar evaluaciones de desempeño (CRUD in-memory)
/// Todos los cambios persisten solo durante la sesión (sin backend)
class EvaluacionProvider extends ChangeNotifier {
  List<Evaluacion> _evaluaciones = [];
  bool _isLoading = false;
  String? _errorMessage;

  /// Obtiene la lista de evaluaciones
  List<Evaluacion> get evaluaciones => List.unmodifiable(_evaluaciones);

  /// Indica si está cargando datos
  bool get isLoading => _isLoading;

  /// Mensaje de error (si existe)
  String? get errorMessage => _errorMessage;

  /// Inicializa el provider cargando los datos mock
  Future<void> initialize() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de carga
      await Future.delayed(const Duration(milliseconds: 300));

      // Cargar datos mock
      _evaluaciones = List.from(MockDataRRHH.evaluaciones);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al cargar evaluaciones: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Obtiene una evaluación por ID
  Evaluacion? getEvaluacionById(String id) {
    try {
      return _evaluaciones.firstWhere((e) => e.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Alias para obtener todas las evaluaciones (compatibilidad)
  List<Evaluacion> obtenerEvaluaciones() {
    return evaluaciones;
  }

  /// Obtiene evaluaciones de un empleado
  List<Evaluacion> getEvaluacionesByEmpleadoId(String empleadoId) {
    return _evaluaciones.where((e) => e.empleadoId == empleadoId).toList()
      ..sort((a, b) => b.fecha.compareTo(a.fecha)); // Más recientes primero
  }

  /// Obtiene la última evaluación de un empleado
  Evaluacion? getUltimaEvaluacionByEmpleadoId(String empleadoId) {
    final evaluacionesEmpleado = getEvaluacionesByEmpleadoId(empleadoId);
    if (evaluacionesEmpleado.isEmpty) return null;
    return evaluacionesEmpleado.first;
  }

  /// Obtiene evaluaciones por estado
  List<Evaluacion> getEvaluacionesByEstado(String estado) {
    return _evaluaciones.where((e) => e.estado == estado).toList();
  }

  /// Obtiene evaluaciones pendientes
  List<Evaluacion> get evaluacionesPendientes {
    return getEvaluacionesByEstado('pendiente');
  }

  /// Obtiene evaluaciones programadas
  List<Evaluacion> get evaluacionesProgramadas {
    return getEvaluacionesByEstado('programada');
  }

  /// Obtiene evaluaciones completadas
  List<Evaluacion> get evaluacionesCompletadas {
    return getEvaluacionesByEstado('completada');
  }

  /// Crea una nueva evaluación
  Future<bool> crearEvaluacion(Evaluacion evaluacion) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      // Validar que el ID sea único
      if (_evaluaciones.any((e) => e.id == evaluacion.id)) {
        _errorMessage = 'Ya existe una evaluación con ese ID';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _evaluaciones.add(evaluacion);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al crear evaluación: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Actualiza una evaluación existente
  Future<bool> actualizarEvaluacion(
      String id, Evaluacion evaluacionActualizada) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      final index = _evaluaciones.indexWhere((e) => e.id == id);
      if (index == -1) {
        _errorMessage = 'Evaluación no encontrada';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _evaluaciones[index] = evaluacionActualizada;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al actualizar evaluación: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Completa una evaluación (cambia estado a 'completada')
  Future<bool> completarEvaluacion(
    String id,
    Map<String, int> competencias,
    String comentario, {
    String? planMejora,
  }) async {
    final evaluacion = getEvaluacionById(id);
    if (evaluacion == null) {
      _errorMessage = 'Evaluación no encontrada';
      notifyListeners();
      return false;
    }

    // Calcular promedio general
    final suma = competencias.values.reduce((a, b) => a + b);
    final promedio = suma / competencias.length;

    final evaluacionActualizada = evaluacion.copyWith(
      competencias: competencias,
      comentario: comentario,
      estado: 'completada',
      planMejora: planMejora,
    );

    return await actualizarEvaluacion(id, evaluacionActualizada);
  }

  /// Elimina una evaluación
  Future<bool> eliminarEvaluacion(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      _evaluaciones.removeWhere((e) => e.id == id);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al eliminar evaluación: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Obtiene promedio de evaluaciones de un empleado
  double? getPromedioEmpleado(String empleadoId) {
    final evaluacionesCompletadas = getEvaluacionesByEmpleadoId(empleadoId)
        .where((e) => e.estado == 'completada')
        .toList();

    if (evaluacionesCompletadas.isEmpty) return null;

    final suma = evaluacionesCompletadas
        .map((e) => e.promedioGeneral)
        .reduce((a, b) => a + b);

    return suma / evaluacionesCompletadas.length;
  }

  /// Obtiene estadísticas de evaluaciones
  Map<String, dynamic> getEstadisticas() {
    final completadas = evaluacionesCompletadas.length;
    final pendientes = evaluacionesPendientes.length;
    final programadas = evaluacionesProgramadas.length;
    final total = _evaluaciones.length;

    // Calcular promedio general de todas las evaluaciones completadas
    double promedioGeneral = 0.0;
    if (completadas > 0) {
      final suma = evaluacionesCompletadas
          .map((e) => e.promedioGeneral)
          .reduce((a, b) => a + b);
      promedioGeneral = suma / completadas;
    }

    return {
      'total': total,
      'completadas': completadas,
      'pendientes': pendientes,
      'programadas': programadas,
      'promedioGeneral': promedioGeneral,
    };
  }

  /// Obtiene distribución de calificaciones
  Map<String, int> getDistribucionCalificaciones() {
    final Map<String, int> distribucion = {
      '5 estrellas': 0,
      '4 estrellas': 0,
      '3 estrellas': 0,
      '2 estrellas': 0,
      '1 estrella': 0,
    };

    for (var evaluacion in evaluacionesCompletadas) {
      final promedio = evaluacion.promedioGeneral.round();
      final key = '$promedio estrella${promedio != 1 ? 's' : ''}';
      distribucion[key] = (distribucion[key] ?? 0) + 1;
    }

    return distribucion;
  }

  /// Limpia el mensaje de error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Recarga los datos desde mock_data
  Future<void> reload() async {
    await initialize();
  }
}
