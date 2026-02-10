import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../data/mock_data.dart';

/// Provider para gestionar información de nómina (solo lectura)
/// La nómina es un área sensible, por lo que en esta demo solo se muestran
/// datos resumidos y no se permite edición (read-only)
class NominaProvider extends ChangeNotifier {
  List<Nomina> _nominas = [];
  bool _isLoading = false;
  String? _errorMessage;

  /// Obtiene la lista de nóminas
  List<Nomina> get nominas => List.unmodifiable(_nominas);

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
      _nominas = List.from(MockDataRRHH.nominas);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al cargar nóminas: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Obtiene una nómina por ID
  Nomina? getNominaById(String id) {
    try {
      return _nominas.firstWhere((n) => n.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Obtiene nómina por periodo (mes/año)
  Nomina? getNominaByPeriodo(DateTime periodo) {
    try {
      return _nominas.firstWhere((n) {
        return n.periodo.year == periodo.year &&
            n.periodo.month == periodo.month;
      });
    } catch (e) {
      return null;
    }
  }

  /// Alias para obtener nómina por periodo (compatibilidad)
  Nomina? obtenerNominaPorPeriodo(DateTime periodo) {
    return getNominaByPeriodo(periodo);
  }

  /// Obtiene nóminas por estado
  List<Nomina> getNominasByEstado(String estado) {
    return _nominas.where((n) => n.estado == estado).toList();
  }

  /// Obtiene nóminas pagadas
  List<Nomina> get nominasPagadas {
    return getNominasByEstado('pagada');
  }

  /// Obtiene nóminas calculadas (listas para pago)
  List<Nomina> get nominasCalculadas {
    return getNominasByEstado('calculada');
  }

  /// Obtiene nóminas pendientes
  List<Nomina> get nominasPendientes {
    return getNominasByEstado('pendiente');
  }

  /// Obtiene la nómina del mes actual
  Nomina? get nominaMesActual {
    final ahora = DateTime.now();
    return getNominaByPeriodo(DateTime(ahora.year, ahora.month, 1));
  }

  /// Obtiene la nómina del mes anterior
  Nomina? get nominaMesAnterior {
    final ahora = DateTime.now();
    final mesAnterior = DateTime(ahora.year, ahora.month - 1, 1);
    return getNominaByPeriodo(mesAnterior);
  }

  /// Obtiene nóminas por año
  List<Nomina> getNominasByAnio(int anio) {
    return _nominas.where((n) => n.periodo.year == anio).toList()
      ..sort((a, b) => b.periodo.compareTo(a.periodo)); // Más recientes primero
  }

  /// Obtiene estadísticas de nómina
  Map<String, dynamic> getEstadisticas() {
    final pagadas = nominasPagadas.length;
    final calculadas = nominasCalculadas.length;
    final pendientes = nominasPendientes.length;
    final total = _nominas.length;

    // Calcular total de empleados en la última nómina pagada
    int totalEmpleados = 0;
    if (nominasPagadas.isNotEmpty) {
      totalEmpleados = nominasPagadas.first.empleadosTotal;
    }

    return {
      'total': total,
      'pagadas': pagadas,
      'calculadas': calculadas,
      'pendientes': pendientes,
      'totalEmpleados': totalEmpleados,
    };
  }

  /// Obtiene historial de nóminas (últimos 12 meses)
  List<Nomina> getHistorial({int meses = 12}) {
    final ahora = DateTime.now();
    final inicio = DateTime(ahora.year, ahora.month - meses, 1);

    return _nominas.where((n) {
      return n.periodo.isAfter(inicio) || n.periodo.isAtSameMomentAs(inicio);
    }).toList()
      ..sort((a, b) => b.periodo.compareTo(a.periodo)); // Más recientes primero
  }

  /// Verifica si una nómina está lista para pago
  bool isNominaListaParaPago(String id) {
    final nomina = getNominaById(id);
    return nomina?.estado == 'calculada';
  }

  /// Verifica si una nómina fue pagada
  bool isNominaPagada(String id) {
    final nomina = getNominaById(id);
    return nomina?.estado == 'pagada';
  }

  /// Obtiene información del próximo pago programado
  Map<String, dynamic>? getProximoPagoProgramado() {
    final nominasCalculadas = this.nominasCalculadas;
    if (nominasCalculadas.isEmpty) return null;

    // Ordenar por fecha de pago
    nominasCalculadas.sort((a, b) {
      if (a.fechaPago == null && b.fechaPago == null) return 0;
      if (a.fechaPago == null) return 1;
      if (b.fechaPago == null) return -1;
      return a.fechaPago!.compareTo(b.fechaPago!);
    });

    final proximaNomina = nominasCalculadas.first;

    return {
      'nominaId': proximaNomina.id,
      'periodo': proximaNomina.periodoFormateado,
      'fechaPago': proximaNomina.fechaPago,
      'empleadosTotal': proximaNomina.empleadosTotal,
    };
  }

  /// NOTA: No se permiten operaciones de escritura (create, update, delete)
  /// ya que la nómina es información sensible y de solo lectura en esta demo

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
