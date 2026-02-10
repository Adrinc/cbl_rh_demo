import 'package:flutter/material.dart';

/// Modelo de Candidato para reclutamiento
class Candidato {
  final String id;
  final String vacanteId;
  final String nombre;
  final String email;
  final String? telefono;
  final String
      estado; // 'revision', 'entrevista_agendada', 'entrevista_completada', 'oferta_enviada', 'contratado', 'rechazado'
  final DateTime fechaAplicacion;
  final String? cv; // Path to CV (simulated)
  final String? notas;

  Candidato({
    required this.id,
    required this.vacanteId,
    required this.nombre,
    required this.email,
    this.telefono,
    required this.estado,
    required this.fechaAplicacion,
    this.cv,
    this.notas,
  });

  /// Color del estado
  Color getEstadoColor() {
    switch (estado.toLowerCase()) {
      case 'revision':
        return const Color(0xFF64748B); // Gray
      case 'entrevista_agendada':
        return const Color(0xFF3B82F6); // Blue
      case 'entrevista_completada':
        return const Color(0xFF8B5CF6); // Purple
      case 'oferta_enviada':
        return const Color(0xFFF59E0B); // Amber
      case 'contratado':
        return const Color(0xFF10B981); // Verde
      case 'rechazado':
        return const Color(0xFFEF4444); // Red
      default:
        return const Color(0xFF64748B);
    }
  }

  /// Icon del estado
  IconData getEstadoIcon() {
    switch (estado.toLowerCase()) {
      case 'revision':
        return Icons.search;
      case 'entrevista_agendada':
        return Icons.event;
      case 'entrevista_completada':
        return Icons.check_circle_outline;
      case 'oferta_enviada':
        return Icons.mail_outline;
      case 'contratado':
        return Icons.verified;
      case 'rechazado':
        return Icons.cancel;
      default:
        return Icons.help_outline;
    }
  }

  /// Texto descriptivo del estado
  String get estadoTexto {
    switch (estado.toLowerCase()) {
      case 'revision':
        return 'En Revisión';
      case 'entrevista_agendada':
        return 'Entrevista Agendada';
      case 'entrevista_completada':
        return 'Entrevista Completada';
      case 'oferta_enviada':
        return 'Oferta Enviada';
      case 'contratado':
        return 'Contratado';
      case 'rechazado':
        return 'Rechazado';
      default:
        return 'Desconocido';
    }
  }

  factory Candidato.fromJson(Map<String, dynamic> json) {
    return Candidato(
      id: json['id'] as String,
      vacanteId: json['vacanteId'] as String,
      nombre: json['nombre'] as String,
      email: json['email'] as String,
      telefono: json['telefono'] as String?,
      estado: json['estado'] as String,
      fechaAplicacion: DateTime.parse(json['fechaAplicacion'] as String),
      cv: json['cv'] as String?,
      notas: json['notas'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'vacanteId': vacanteId,
      'nombre': nombre,
      'email': email,
      'telefono': telefono,
      'estado': estado,
      'fechaAplicacion': fechaAplicacion.toIso8601String(),
      'cv': cv,
      'notas': notas,
    };
  }

  Candidato copyWith({
    String? id,
    String? vacanteId,
    String? nombre,
    String? email,
    String? telefono,
    String? estado,
    DateTime? fechaAplicacion,
    String? cv,
    String? notas,
  }) {
    return Candidato(
      id: id ?? this.id,
      vacanteId: vacanteId ?? this.vacanteId,
      nombre: nombre ?? this.nombre,
      email: email ?? this.email,
      telefono: telefono ?? this.telefono,
      estado: estado ?? this.estado,
      fechaAplicacion: fechaAplicacion ?? this.fechaAplicacion,
      cv: cv ?? this.cv,
      notas: notas ?? this.notas,
    );
  }
}
