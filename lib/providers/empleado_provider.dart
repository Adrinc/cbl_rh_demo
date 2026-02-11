import 'package:flutter/foundation.dart';
import 'package:pluto_grid/pluto_grid.dart';
import '../models/models.dart';
import '../data/mock_data.dart';

/// Provider para gestionar empleados (CRUD in-memory)
/// Todos los cambios persisten solo durante la sesión (sin backend)
class EmpleadoProvider extends ChangeNotifier {
  List<Empleado> _empleados = [];
  List<PlutoRow> empleadosRows = [];
  bool _isLoading = false;
  String? _errorMessage;

  /// Obtiene la lista de empleados
  List<Empleado> get empleados => List.unmodifiable(_empleados);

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
      _empleados = List.from(MockDataRRHH.empleados);
      _buildEmpleadosRows();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al cargar empleados: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Obtiene un empleado por ID
  Empleado? getEmpleadoById(String id) {
    try {
      return _empleados.firstWhere((e) => e.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Construye las filas de PlutoGrid desde la lista de empleados
  void _buildEmpleadosRows() {
    empleadosRows.clear();

    for (Empleado empleado in _empleados) {
      empleadosRows.add(PlutoRow(cells: {
        'foto': PlutoCell(value: empleado.foto ?? ''),
        'nombre': PlutoCell(value: empleado.nombreCompleto),
        'puesto': PlutoCell(value: empleado.puesto),
        'area': PlutoCell(value: empleado.area),
        'antiguedad': PlutoCell(
          value:
              '${DateTime.now().difference(empleado.fechaIngreso).inDays ~/ 365} años',
        ),
        'estado': PlutoCell(value: empleado.estado),
        'evaluacion': PlutoCell(
          value: empleado.ultimaEvaluacion?.toString().split(' ')[0] ??
              'Pendiente',
        ),
        'acciones': PlutoCell(value: ''),
        '_objeto': PlutoCell(value: empleado),
      }));
    }
  }

  /// Alias para obtener todos los empleados (compatibilidad)
  List<Empleado> obtenerEmpleados() {
    return empleados;
  }

  /// Alias para crear empleado (compatibilidad)
  Future<bool> crearEmpleado(Empleado empleado) async {
    return await createEmpleado(empleado);
  }

  /// Alias para actualizar empleado (compatibilidad)
  Future<bool> actualizarEmpleado(
      String id, Empleado empleadoActualizado) async {
    return await updateEmpleado(id, empleadoActualizado);
  }

  /// Alias para eliminar empleado (compatibilidad)
  Future<bool> eliminarEmpleado(String id) async {
    return await deleteEmpleado(id);
  }

  /// Obtiene empleados por área
  List<Empleado> getEmpleadosByArea(String area) {
    return _empleados.where((e) => e.area == area).toList();
  }

  /// Obtiene empleados por estado
  List<Empleado> getEmpleadosByEstado(String estado) {
    return _empleados.where((e) => e.estado == estado).toList();
  }

  /// Obtiene empleados activos
  List<Empleado> get empleadosActivos {
    return _empleados.where((e) => e.estado == 'activo').toList();
  }

  /// Filtra empleados por texto (busca en nombre, apellido, puesto, email)
  List<Empleado> searchEmpleados(String query) {
    if (query.isEmpty) return empleados;

    final lowerQuery = query.toLowerCase();
    return _empleados.where((e) {
      return e.nombre.toLowerCase().contains(lowerQuery) ||
          e.apellido.toLowerCase().contains(lowerQuery) ||
          e.nombreCompleto.toLowerCase().contains(lowerQuery) ||
          e.puesto.toLowerCase().contains(lowerQuery) ||
          (e.email?.toLowerCase().contains(lowerQuery) ?? false);
    }).toList();
  }

  /// Crea un nuevo empleado
  Future<bool> createEmpleado(Empleado empleado) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      // Validar que el ID sea único
      if (_empleados.any((e) => e.id == empleado.id)) {
        _errorMessage = 'Ya existe un empleado con ese ID';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _empleados.add(empleado);
      _buildEmpleadosRows();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al crear empleado: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Actualiza un empleado existente
  Future<bool> updateEmpleado(String id, Empleado empleadoActualizado) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      final index = _empleados.indexWhere((e) => e.id == id);
      if (index == -1) {
        _errorMessage = 'Empleado no encontrado';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _empleados[index] = empleadoActualizado;
      _buildEmpleadosRows();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al actualizar empleado: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Elimina un empleado (cambiar estado a 'inactivo' en vez de borrar)
  Future<bool> deleteEmpleado(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      final empleado = getEmpleadoById(id);
      if (empleado == null) {
        _errorMessage = 'Empleado no encontrado';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Cambiar estado a inactivo en lugar de eliminar
      final empleadoInactivo = empleado.copyWith(estado: 'inactivo');
      return await updateEmpleado(id, empleadoInactivo);
    } catch (e) {
      _errorMessage = 'Error al eliminar empleado: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Cambia el estado de un empleado
  Future<bool> cambiarEstadoEmpleado(String id, String nuevoEstado) async {
    final empleado = getEmpleadoById(id);
    if (empleado == null) {
      _errorMessage = 'Empleado no encontrado';
      notifyListeners();
      return false;
    }

    final empleadoActualizado = empleado.copyWith(estado: nuevoEstado);
    return await updateEmpleado(id, empleadoActualizado);
  }

  /// Obtiene estadísticas de empleados
  Map<String, int> getEstadisticas() {
    return {
      'total': _empleados.length,
      'activos': empleadosActivos.length,
      'vacaciones': getEmpleadosByEstado('vacaciones').length,
      'evaluacion': getEmpleadosByEstado('evaluacion').length,
      'permiso': getEmpleadosByEstado('permiso').length,
      'incapacidad': getEmpleadosByEstado('incapacidad').length,
      'inactivos': getEmpleadosByEstado('inactivo').length,
    };
  }

  /// Obtiene distribución de empleados por área
  Map<String, int> getDistribucionPorArea() {
    final Map<String, int> distribucion = {};
    for (var empleado in _empleados) {
      distribucion[empleado.area] = (distribucion[empleado.area] ?? 0) + 1;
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
