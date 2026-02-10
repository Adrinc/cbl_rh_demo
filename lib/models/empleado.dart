import 'package:flutter/material.dart';

/// Modelo de Empleado para el sistema de RRHH
class Empleado {
  final String id;
  final String nombre;
  final String apellido;
  final String? foto; // Path relativo en assets/images/avatares/
  final String puesto;
  final String area; // 'TI', 'RRHH', 'Ventas', 'Operaciones', etc.
  final DateTime fechaIngreso;
  final String
      estado; // 'activo', 'vacaciones', 'incapacidad', 'permiso', 'evaluacion', 'inactivo', 'suspendido'
  final String? email;
  final String? telefono;
  final DateTime? ultimaEvaluacion;
  final double? promedioEvaluacion; // 1.0-5.0 estrellas
  final String? notas;

  Empleado({
    required this.id,
    required this.nombre,
    required this.apellido,
    this.foto,
    required this.puesto,
    required this.area,
    required this.fechaIngreso,
    required this.estado,
    this.email,
    this.telefono,
    this.ultimaEvaluacion,
    this.promedioEvaluacion,
    this.notas,
  });

  /// Nombre completo del empleado
  String get nombreCompleto => '$nombre $apellido';

  /// Antigüedad en años (calculado)
  int get antiguedadAnios {
    final now = DateTime.now();
    return now.year - fechaIngreso.year;
  }

  /// Antigüedad en meses dentro del año actual
  int get antiguedadMeses {
    final now = DateTime.now();
    int meses = now.month - fechaIngreso.month;
    if (meses < 0) meses += 12;
    return meses;
  }

  /// Estado badge color según el estado del empleado
  Color getEstadoColor() {
    switch (estado.toLowerCase()) {
      case 'activo':
        return const Color(0xFF10B981); // Verde
      case 'vacaciones':
        return const Color(0xFF3B82F6); // Azul
      case 'evaluacion':
        return const Color(0xFF8B5CF6); // Purple
      case 'incapacidad':
        return const Color(0xFFF59E0B); // Amber
      case 'permiso':
        return const Color(0xFF64748B); // Gray
      case 'inactivo':
        return const Color(0xFFEF4444); // Red
      case 'suspendido':
        return const Color(0xFF991B1B); // Dark red
      default:
        return const Color(0xFF64748B); // Gray default
    }
  }

  /// Estado icon según el estado del empleado
  IconData getEstadoIcon() {
    switch (estado.toLowerCase()) {
      case 'activo':
        return Icons.check_circle;
      case 'vacaciones':
        return Icons.beach_access;
      case 'evaluacion':
        return Icons.star;
      case 'incapacidad':
        return Icons.medical_services;
      case 'permiso':
        return Icons.event_busy;
      case 'inactivo':
        return Icons.cancel;
      case 'suspendido':
        return Icons.block;
      default:
        return Icons.help_outline;
    }
  }

  /// Factory para crear desde JSON (si se necesita)
  factory Empleado.fromJson(Map<String, dynamic> json) {
    return Empleado(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      apellido: json['apellido'] as String,
      foto: json['foto'] as String?,
      puesto: json['puesto'] as String,
      area: json['area'] as String,
      fechaIngreso: DateTime.parse(json['fechaIngreso'] as String),
      estado: json['estado'] as String,
      email: json['email'] as String?,
      telefono: json['telefono'] as String?,
      ultimaEvaluacion: json['ultimaEvaluacion'] != null
          ? DateTime.parse(json['ultimaEvaluacion'] as String)
          : null,
      promedioEvaluacion: json['promedioEvaluacion'] != null
          ? (json['promedioEvaluacion'] as num).toDouble()
          : null,
      notas: json['notas'] as String?,
    );
  }

  /// Convertir a JSON (si se necesita)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'apellido': apellido,
      'foto': foto,
      'puesto': puesto,
      'area': area,
      'fechaIngreso': fechaIngreso.toIso8601String(),
      'estado': estado,
      'email': email,
      'telefono': telefono,
      'ultimaEvaluacion': ultimaEvaluacion?.toIso8601String(),
      'promedioEvaluacion': promedioEvaluacion,
      'notas': notas,
    };
  }

  /// CopyWith para inmutabilidad
  Empleado copyWith({
    String? id,
    String? nombre,
    String? apellido,
    String? foto,
    String? puesto,
    String? area,
    DateTime? fechaIngreso,
    String? estado,
    String? email,
    String? telefono,
    DateTime? ultimaEvaluacion,
    double? promedioEvaluacion,
    String? notas,
  }) {
    return Empleado(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      apellido: apellido ?? this.apellido,
      foto: foto ?? this.foto,
      puesto: puesto ?? this.puesto,
      area: area ?? this.area,
      fechaIngreso: fechaIngreso ?? this.fechaIngreso,
      estado: estado ?? this.estado,
      email: email ?? this.email,
      telefono: telefono ?? this.telefono,
      ultimaEvaluacion: ultimaEvaluacion ?? this.ultimaEvaluacion,
      promedioEvaluacion: promedioEvaluacion ?? this.promedioEvaluacion,
      notas: notas ?? this.notas,
    );
  }
}
