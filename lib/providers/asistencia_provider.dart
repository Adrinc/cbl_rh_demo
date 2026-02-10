import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../data/mock_data.dart';

/// Provider para gestionar asistencias (CRUD in-memory)
/// Todos los cambios persisten solo durante la sesión (sin backend)
class AsistenciaProvider extends ChangeNotifier {
  List<Asistencia> _asistencias = [];
  bool _isLoading = false;
  String? _errorMessage;

  /// Obtiene la lista de asistencias
  List<Asistencia> get asistencias => List.unmodifiable(_asistencias);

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

      // Cargar datos mock (generados dinámicamente)
      _asistencias = List.from(MockDataRRHH.asistencias);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al cargar asistencias: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Obtiene asistencias de un empleado
  List<Asistencia> getAsistenciasByEmpleadoId(String empleadoId) {
    return _asistencias.where((a) => a.empleadoId == empleadoId).toList();
  }

  /// Alias para obtener todas las asistencias (compatibilidad)
  List<Asistencia> obtenerAsistencias() {
    return asistencias;
  }

  /// Alias para obtener asistencias de un empleado (compatibilidad)
  List<Asistencia> obtenerAsistenciasEmpleado(String empleadoId) {
    return getAsistenciasByEmpleadoId(empleadoId);
  }

  /// Obtiene asistencias de un empleado en un rango de fechas
  List<Asistencia> getAsistenciasByEmpleadoAndDateRange(
    String empleadoId,
    DateTime inicio,
    DateTime fin,
  ) {
    return _asistencias.where((a) {
      return a.empleadoId == empleadoId &&
          a.fecha.isAfter(inicio.subtract(const Duration(days: 1))) &&
          a.fecha.isBefore(fin.add(const Duration(days: 1)));
    }).toList();
  }

  /// Obtiene asistencias de una fecha específica
  List<Asistencia> getAsistenciasByFecha(DateTime fecha) {
    return _asistencias.where((a) {
      return a.fecha.year == fecha.year &&
          a.fecha.month == fecha.month &&
          a.fecha.day == fecha.day;
    }).toList();
  }

  /// Obtiene asistencias por tipo
  List<Asistencia> getAsistenciasByTipo(String tipo) {
    return _asistencias.where((a) => a.tipo == tipo).toList();
  }

  /// Obtiene asistencia de un empleado en una fecha específica
  Asistencia? getAsistenciaByEmpleadoAndFecha(
      String empleadoId, DateTime fecha) {
    try {
      return _asistencias.firstWhere((a) {
        return a.empleadoId == empleadoId &&
            a.fecha.year == fecha.year &&
            a.fecha.month == fecha.month &&
            a.fecha.day == fecha.day;
      });
    } catch (e) {
      return null;
    }
  }

  /// Registra una nueva asistencia
  Future<bool> registrarAsistencia(Asistencia asistencia) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      // Validar que no exista ya una asistencia para ese empleado en esa fecha
      final existente = getAsistenciaByEmpleadoAndFecha(
        asistencia.empleadoId,
        asistencia.fecha,
      );

      if (existente != null) {
        _errorMessage =
            'Ya existe un registro de asistencia para este empleado en esta fecha';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _asistencias.add(asistencia);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al registrar asistencia: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Actualiza una asistencia existente
  Future<bool> actualizarAsistencia(
      String id, Asistencia asistenciaActualizada) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      final index = _asistencias.indexWhere((a) => a.id == id);
      if (index == -1) {
        _errorMessage = 'Asistencia no encontrada';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _asistencias[index] = asistenciaActualizada;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al actualizar asistencia: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Elimina una asistencia
  Future<bool> eliminarAsistencia(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      _asistencias.removeWhere((a) => a.id == id);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al eliminar asistencia: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Obtiene estadísticas de asistencia de un empleado
  Map<String, dynamic> getEstadisticasEmpleado(String empleadoId,
      {DateTime? mes}) {
    final asistenciasEmpleado = mes != null
        ? getAsistenciasByEmpleadoAndDateRange(
            empleadoId,
            DateTime(mes.year, mes.month, 1),
            DateTime(mes.year, mes.month + 1, 0),
          )
        : getAsistenciasByEmpleadoId(empleadoId);

    final presentes =
        asistenciasEmpleado.where((a) => a.tipo == 'presente').length;
    final tardes = asistenciasEmpleado.where((a) => a.tipo == 'tarde').length;
    final faltas = asistenciasEmpleado.where((a) => a.tipo == 'falta').length;
    final justificadas =
        asistenciasEmpleado.where((a) => a.tipo == 'justificada').length;
    final total = asistenciasEmpleado.length;

    return {
      'total': total,
      'presentes': presentes,
      'tardes': tardes,
      'faltas': faltas,
      'justificadas': justificadas,
      'puntualidad':
          total > 0 ? (presentes / total * 100).toStringAsFixed(1) : '0.0',
    };
  }

  /// Obtiene estadísticas generales de asistencia del mes actual
  Map<String, dynamic> getEstadisticasGenerales() {
    final hoy = DateTime.now();
    final asistenciasDelMes = _asistencias.where((a) {
      return a.fecha.year == hoy.year && a.fecha.month == hoy.month;
    }).toList();

    final presentes =
        asistenciasDelMes.where((a) => a.tipo == 'presente').length;
    final tardes = asistenciasDelMes.where((a) => a.tipo == 'tarde').length;
    final faltas = asistenciasDelMes.where((a) => a.tipo == 'falta').length;
    final justificadas =
        asistenciasDelMes.where((a) => a.tipo == 'justificada').length;
    final total = asistenciasDelMes.length;

    return {
      'total': total,
      'presentes': presentes,
      'tardes': tardes,
      'faltas': faltas,
      'justificadas': justificadas,
      'porcentajePuntualidad': total > 0 ? (presentes / total * 100) : 0.0,
    };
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
