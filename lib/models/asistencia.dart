import 'package:flutter/material.dart';

/// Modelo de Asistencia para control de horarios
class Asistencia {
  final String id;
  final String empleadoId;
  final DateTime fecha;
  final String
      tipo; // 'presente', 'tarde', 'falta', 'justificada', 'vacaciones', 'incapacidad'
  final TimeOfDay? horaEntrada;
  final TimeOfDay? horaSalida;
  final String? nota;
  final int? minutosRetraso;

  Asistencia({
    required this.id,
    required this.empleadoId,
    required this.fecha,
    required this.tipo,
    this.horaEntrada,
    this.horaSalida,
    this.nota,
    this.minutosRetraso,
  });

  /// Color badge según tipo de asistencia
  Color getTipoColor() {
    switch (tipo.toLowerCase()) {
      case 'presente':
        return const Color(0xFF10B981); // Verde
      case 'tarde':
        return const Color(0xFFF59E0B); // Amber
      case 'falta':
        return const Color(0xFFEF4444); // Red
      case 'justificada':
        return const Color(0xFF3B82F6); // Blue
      case 'vacaciones':
        return const Color(0xFF8B5CF6); // Purple
      case 'incapacidad':
        return const Color(0xFF64748B); // Gray
      default:
        return const Color(0xFF64748B);
    }
  }

  /// Icon según tipo de asistencia
  IconData getTipoIcon() {
    switch (tipo.toLowerCase()) {
      case 'presente':
        return Icons.check_circle;
      case 'tarde':
        return Icons.schedule;
      case 'falta':
        return Icons.cancel;
      case 'justificada':
        return Icons.event_note;
      case 'vacaciones':
        return Icons.beach_access;
      case 'incapacidad':
        return Icons.medical_services;
      default:
        return Icons.help_outline;
    }
  }

  /// Formato de hora entrada (HH:mm)
  String get horaEntradaFormato {
    if (horaEntrada == null) return '-';
    return '${horaEntrada!.hour.toString().padLeft(2, '0')}:${horaEntrada!.minute.toString().padLeft(2, '0')}';
  }

  /// Formato de hora salida (HH:mm)
  String get horaSalidaFormato {
    if (horaSalida == null) return '-';
    return '${horaSalida!.hour.toString().padLeft(2, '0')}:${horaSalida!.minute.toString().padLeft(2, '0')}';
  }

  factory Asistencia.fromJson(Map<String, dynamic> json) {
    return Asistencia(
      id: json['id'] as String,
      empleadoId: json['empleadoId'] as String,
      fecha: DateTime.parse(json['fecha'] as String),
      tipo: json['tipo'] as String,
      horaEntrada: json['horaEntrada'] != null
          ? TimeOfDay(
              hour: json['horaEntrada']['hour'] as int,
              minute: json['horaEntrada']['minute'] as int,
            )
          : null,
      horaSalida: json['horaSalida'] != null
          ? TimeOfDay(
              hour: json['horaSalida']['hour'] as int,
              minute: json['horaSalida']['minute'] as int,
            )
          : null,
      nota: json['nota'] as String?,
      minutosRetraso: json['minutosRetraso'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'empleadoId': empleadoId,
      'fecha': fecha.toIso8601String(),
      'tipo': tipo,
      'horaEntrada': horaEntrada != null
          ? {'hour': horaEntrada!.hour, 'minute': horaEntrada!.minute}
          : null,
      'horaSalida': horaSalida != null
          ? {'hour': horaSalida!.hour, 'minute': horaSalida!.minute}
          : null,
      'nota': nota,
      'minutosRetraso': minutosRetraso,
    };
  }

  Asistencia copyWith({
    String? id,
    String? empleadoId,
    DateTime? fecha,
    String? tipo,
    TimeOfDay? horaEntrada,
    TimeOfDay? horaSalida,
    String? nota,
    int? minutosRetraso,
  }) {
    return Asistencia(
      id: id ?? this.id,
      empleadoId: empleadoId ?? this.empleadoId,
      fecha: fecha ?? this.fecha,
      tipo: tipo ?? this.tipo,
      horaEntrada: horaEntrada ?? this.horaEntrada,
      horaSalida: horaSalida ?? this.horaSalida,
      nota: nota ?? this.nota,
      minutosRetraso: minutosRetraso ?? this.minutosRetraso,
    );
  }
}
