import 'package:flutter/material.dart';

/// Modelo de Evaluación de Desempeño
class Evaluacion {
  final String id;
  final String empleadoId;
  final DateTime fecha;
  final Map<String, int>
      competencias; // 'liderazgo': 4, 'trabajo_equipo': 5, etc. (1-5 estrellas)
  final String comentario;
  final String evaluador; // Nombre del evaluador
  final String estado; // 'pendiente', 'completada', 'programada'
  final String? planMejora;

  Evaluacion({
    required this.id,
    required this.empleadoId,
    required this.fecha,
    required this.competencias,
    required this.comentario,
    required this.evaluador,
    required this.estado,
    this.planMejora,
  });

  /// Promedio general de todas las competencias
  double get promedioGeneral {
    if (competencias.isEmpty) return 0.0;
    final sum = competencias.values.reduce((a, b) => a + b);
    return sum / competencias.length;
  }

  /// Color del estado
  Color getEstadoColor() {
    switch (estado.toLowerCase()) {
      case 'completada':
        return const Color(0xFF10B981); // Verde
      case 'pendiente':
        return const Color(0xFFF59E0B); // Amber
      case 'programada':
        return const Color(0xFF3B82F6); // Blue
      default:
        return const Color(0xFF64748B); // Gray
    }
  }

  /// Icon del estado
  IconData getEstadoIcon() {
    switch (estado.toLowerCase()) {
      case 'completada':
        return Icons.check_circle;
      case 'pendiente':
        return Icons.pending;
      case 'programada':
        return Icons.schedule;
      default:
        return Icons.help_outline;
    }
  }

  /// Obtener calificación de una competencia específica
  int? getCompetencia(String nombre) {
    return competencias[nombre];
  }

  /// Competencias disponibles (lista de nombres)
  List<String> get competenciasNombres => competencias.keys.toList();

  factory Evaluacion.fromJson(Map<String, dynamic> json) {
    return Evaluacion(
      id: json['id'] as String,
      empleadoId: json['empleadoId'] as String,
      fecha: DateTime.parse(json['fecha'] as String),
      competencias: Map<String, int>.from(json['competencias'] as Map),
      comentario: json['comentario'] as String,
      evaluador: json['evaluador'] as String,
      estado: json['estado'] as String,
      planMejora: json['planMejora'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'empleadoId': empleadoId,
      'fecha': fecha.toIso8601String(),
      'competencias': competencias,
      'comentario': comentario,
      'evaluador': evaluador,
      'estado': estado,
      'planMejora': planMejora,
    };
  }

  Evaluacion copyWith({
    String? id,
    String? empleadoId,
    DateTime? fecha,
    Map<String, int>? competencias,
    String? comentario,
    String? evaluador,
    String? estado,
    String? planMejora,
  }) {
    return Evaluacion(
      id: id ?? this.id,
      empleadoId: empleadoId ?? this.empleadoId,
      fecha: fecha ?? this.fecha,
      competencias: competencias ?? this.competencias,
      comentario: comentario ?? this.comentario,
      evaluador: evaluador ?? this.evaluador,
      estado: estado ?? this.estado,
      planMejora: planMejora ?? this.planMejora,
    );
  }
}
