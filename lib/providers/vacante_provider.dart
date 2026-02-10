import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../data/mock_data.dart';

/// Provider para gestionar vacantes y candidatos (CRUD in-memory)
/// Todos los cambios persisten solo durante la sesión (sin backend)
class VacanteProvider extends ChangeNotifier {
  List<Vacante> _vacantes = [];
  List<Candidato> _candidatos = [];
  bool _isLoading = false;
  String? _errorMessage;

  /// Obtiene la lista de vacantes
  List<Vacante> get vacantes => List.unmodifiable(_vacantes);

  /// Obtiene la lista de candidatos
  List<Candidato> get candidatos => List.unmodifiable(_candidatos);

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
      _vacantes = List.from(MockDataRRHH.vacantes);
      _candidatos = List.from(MockDataRRHH.candidatos);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al cargar vacantes: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  // ========== MÉTODOS DE VACANTES ==========

  /// Obtiene una vacante por ID
  Vacante? getVacanteById(String id) {
    try {
      return _vacantes.firstWhere((v) => v.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Obtiene vacantes por estado
  List<Vacante> getVacantesByEstado(String estado) {
    return _vacantes.where((v) => v.estado == estado).toList();
  }

  /// Obtiene vacantes abiertas
  List<Vacante> get vacantesAbiertas {
    return _vacantes.where((v) => v.estaAbierta).toList();
  }

  /// Obtiene vacantes por área
  List<Vacante> getVacantesByArea(String area) {
    return _vacantes.where((v) => v.area == area).toList();
  }

  /// Crea una nueva vacante
  Future<bool> crearVacante(Vacante vacante) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      // Validar que el ID sea único
      if (_vacantes.any((v) => v.id == vacante.id)) {
        _errorMessage = 'Ya existe una vacante con ese ID';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _vacantes.add(vacante);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al crear vacante: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Actualiza una vacante existente
  Future<bool> actualizarVacante(String id, Vacante vacanteActualizada) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      final index = _vacantes.indexWhere((v) => v.id == id);
      if (index == -1) {
        _errorMessage = 'Vacante no encontrada';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _vacantes[index] = vacanteActualizada;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al actualizar vacante: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Cambia el estado de una vacante
  Future<bool> cambiarEstadoVacante(String id, String nuevoEstado) async {
    final vacante = getVacanteById(id);
    if (vacante == null) {
      _errorMessage = 'Vacante no encontrada';
      notifyListeners();
      return false;
    }

    final vacanteActualizada = vacante.copyWith(
      estado: nuevoEstado,
      fechaCierre: nuevoEstado == 'cerrada' ? DateTime.now() : null,
    );
    return await actualizarVacante(id, vacanteActualizada);
  }

  /// Elimina una vacante
  Future<bool> eliminarVacante(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      // Eliminar también los candidatos asociados
      _candidatos.removeWhere((c) => c.vacanteId == id);
      _vacantes.removeWhere((v) => v.id == id);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al eliminar vacante: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // ========== MÉTODOS DE CANDIDATOS ==========

  /// Obtiene candidatos de una vacante
  List<Candidato> getCandidatosByVacanteId(String vacanteId) {
    return _candidatos.where((c) => c.vacanteId == vacanteId).toList();
  }

  /// Alias para obtener candidatos de vacante (compatibilidad)
  List<Candidato> obtenerCandidatosVacante(String vacanteId) {
    return getCandidatosByVacanteId(vacanteId);
  }

  /// Obtiene un candidato por ID
  Candidato? getCandidatoById(String id) {
    try {
      return _candidatos.firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Obtiene candidatos por estado
  List<Candidato> getCandidatosByEstado(String estado) {
    return _candidatos.where((c) => c.estado == estado).toList();
  }

  /// Agrega un candidato a una vacante
  Future<bool> agregarCandidato(Candidato candidato) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      // Validar que la vacante exista
      final vacante = getVacanteById(candidato.vacanteId);
      if (vacante == null) {
        _errorMessage = 'La vacante no existe';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Validar que el ID sea único
      if (_candidatos.any((c) => c.id == candidato.id)) {
        _errorMessage = 'Ya existe un candidato con ese ID';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _candidatos.add(candidato);

      // Actualizar contador de candidatos en la vacante
      final vacanteActualizada = vacante.copyWith(
        candidatosTotal: vacante.candidatosTotal + 1,
      );
      await actualizarVacante(vacante.id, vacanteActualizada);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al agregar candidato: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Actualiza un candidato existente
  Future<bool> actualizarCandidato(
      String id, Candidato candidatoActualizado) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      final index = _candidatos.indexWhere((c) => c.id == id);
      if (index == -1) {
        _errorMessage = 'Candidato no encontrado';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _candidatos[index] = candidatoActualizado;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al actualizar candidato: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Cambia el estado de un candidato
  Future<bool> cambiarEstadoCandidato(String id, String nuevoEstado) async {
    final candidato = getCandidatoById(id);
    if (candidato == null) {
      _errorMessage = 'Candidato no encontrado';
      notifyListeners();
      return false;
    }

    final candidatoActualizado = candidato.copyWith(estado: nuevoEstado);
    return await actualizarCandidato(id, candidatoActualizado);
  }

  /// Elimina un candidato
  Future<bool> eliminarCandidato(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simular delay de operación
      await Future.delayed(const Duration(milliseconds: 200));

      final candidato = getCandidatoById(id);
      if (candidato != null) {
        // Actualizar contador de candidatos en la vacante
        final vacante = getVacanteById(candidato.vacanteId);
        if (vacante != null) {
          final vacanteActualizada = vacante.copyWith(
            candidatosTotal: vacante.candidatosTotal - 1,
          );
          await actualizarVacante(vacante.id, vacanteActualizada);
        }
      }

      _candidatos.removeWhere((c) => c.id == id);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al eliminar candidato: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // ========== ESTADÍSTICAS ==========

  /// Obtiene estadísticas de reclutamiento
  Map<String, dynamic> getEstadisticas() {
    final vacantesAbiertas = getVacantesByEstado('abierta').length;
    final vacantesCerradas = getVacantesByEstado('cerrada').length;
    final candidatosTotal = _candidatos.length;
    final candidatosContratados = getCandidatosByEstado('contratado').length;

    return {
      'vacantesAbiertas': vacantesAbiertas,
      'vacantesCerradas': vacantesCerradas,
      'candidatosTotal': candidatosTotal,
      'candidatosContratados': candidatosContratados,
      'candidatosPorVacante': vacantesAbiertas > 0
          ? (candidatosTotal / vacantesAbiertas).toStringAsFixed(1)
          : '0.0',
    };
  }

  /// Obtiene distribución de candidatos por estado
  Map<String, int> getDistribucionCandidatos() {
    final Map<String, int> distribucion = {
      'revision': 0,
      'entrevista_agendada': 0,
      'entrevista_completada': 0,
      'oferta_enviada': 0,
      'contratado': 0,
      'rechazado': 0,
    };

    for (var candidato in _candidatos) {
      distribucion[candidato.estado] =
          (distribucion[candidato.estado] ?? 0) + 1;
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
