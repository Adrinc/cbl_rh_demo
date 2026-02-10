import 'package:flutter/material.dart';

/// Modelo de Vacante (Job Opening)
class Vacante {
  final String id;
  final String titulo;
  final String area;
  final String descripcion;
  final String estado; // 'abierta', 'en_proceso', 'cerrada', 'cancelada'
  final int candidatosTotal;
  final DateTime fechaApertura;
  final DateTime? fechaCierre;
  final List<String> requisitos;

  Vacante({
    required this.id,
    required this.titulo,
    required this.area,
    required this.descripcion,
    required this.estado,
    required this.candidatosTotal,
    required this.fechaApertura,
    this.fechaCierre,
    required this.requisitos,
  });

  /// Color del estado
  Color getEstadoColor() {
    switch (estado.toLowerCase()) {
      case 'abierta':
        return const Color(0xFF10B981); // Verde
      case 'en_proceso':
        return const Color(0xFF3B82F6); // Blue
      case 'cerrada':
        return const Color(0xFF64748B); // Gray
      case 'cancelada':
        return const Color(0xFFEF4444); // Red
      default:
        return const Color(0xFF64748B);
    }
  }

  /// Icon del estado
  IconData getEstadoIcon() {
    switch (estado.toLowerCase()) {
      case 'abierta':
        return Icons.work_outline;
      case 'en_proceso':
        return Icons.pending_actions;
      case 'cerrada':
        return Icons.check_circle;
      case 'cancelada':
        return Icons.cancel;
      default:
        return Icons.help_outline;
    }
  }

  /// ¿Está actualmente abierta?
  bool get estaAbierta =>
      estado.toLowerCase() == 'abierta' || estado.toLowerCase() == 'en_proceso';

  factory Vacante.fromJson(Map<String, dynamic> json) {
    return Vacante(
      id: json['id'] as String,
      titulo: json['titulo'] as String,
      area: json['area'] as String,
      descripcion: json['descripcion'] as String,
      estado: json['estado'] as String,
      candidatosTotal: json['candidatosTotal'] as int,
      fechaApertura: DateTime.parse(json['fechaApertura'] as String),
      fechaCierre: json['fechaCierre'] != null
          ? DateTime.parse(json['fechaCierre'] as String)
          : null,
      requisitos: List<String>.from(json['requisitos'] as List),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'area': area,
      'descripcion': descripcion,
      'estado': estado,
      'candidatosTotal': candidatosTotal,
      'fechaApertura': fechaApertura.toIso8601String(),
      'fechaCierre': fechaCierre?.toIso8601String(),
      'requisitos': requisitos,
    };
  }

  Vacante copyWith({
    String? id,
    String? titulo,
    String? area,
    String? descripcion,
    String? estado,
    int? candidatosTotal,
    DateTime? fechaApertura,
    DateTime? fechaCierre,
    List<String>? requisitos,
  }) {
    return Vacante(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      area: area ?? this.area,
      descripcion: descripcion ?? this.descripcion,
      estado: estado ?? this.estado,
      candidatosTotal: candidatosTotal ?? this.candidatosTotal,
      fechaApertura: fechaApertura ?? this.fechaApertura,
      fechaCierre: fechaCierre ?? this.fechaCierre,
      requisitos: requisitos ?? this.requisitos,
    );
  }
}
