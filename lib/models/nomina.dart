import 'package:flutter/material.dart';

/// Modelo de Nómina (Payroll - simplified para demo)
class Nomina {
  final String id;
  final DateTime periodo; // Month/year
  final String estado; // 'calculada', 'pendiente', 'pagada'
  final int empleadosTotal;
  final DateTime? fechaPago;

  Nomina({
    required this.id,
    required this.periodo,
    required this.estado,
    required this.empleadosTotal,
    this.fechaPago,
  });

  /// Color del estado
  Color getEstadoColor() {
    switch (estado.toLowerCase()) {
      case 'calculada':
        return const Color(0xFF3B82F6); // Blue
      case 'pendiente':
        return const Color(0xFFF59E0B); // Amber
      case 'pagada':
        return const Color(0xFF10B981); // Verde
      default:
        return const Color(0xFF64748B); // Gray
    }
  }

  /// Icon del estado
  IconData getEstadoIcon() {
    switch (estado.toLowerCase()) {
      case 'calculada':
        return Icons.calculate;
      case 'pendiente':
        return Icons.pending;
      case 'pagada':
        return Icons.check_circle;
      default:
        return Icons.help_outline;
    }
  }

  /// Nombre del mes del periodo
  String get periodoMes {
    const meses = [
      'Enero',
      'Febrero',
      'Marzo',
      'Abril',
      'Mayo',
      'Junio',
      'Julio',
      'Agosto',
      'Septiembre',
      'Octubre',
      'Noviembre',
      'Diciembre'
    ];
    return meses[periodo.month - 1];
  }

  /// Año del periodo
  int get periodoAnio => periodo.year;

  /// Periodo formateado "Enero 2026"
  String get periodoFormateado => '$periodoMes $periodoAnio';

  factory Nomina.fromJson(Map<String, dynamic> json) {
    return Nomina(
      id: json['id'] as String,
      periodo: DateTime.parse(json['periodo'] as String),
      estado: json['estado'] as String,
      empleadosTotal: json['empleadosTotal'] as int,
      fechaPago: json['fechaPago'] != null
          ? DateTime.parse(json['fechaPago'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'periodo': periodo.toIso8601String(),
      'estado': estado,
      'empleadosTotal': empleadosTotal,
      'fechaPago': fechaPago?.toIso8601String(),
    };
  }

  Nomina copyWith({
    String? id,
    DateTime? periodo,
    String? estado,
    int? empleadosTotal,
    DateTime? fechaPago,
  }) {
    return Nomina(
      id: id ?? this.id,
      periodo: periodo ?? this.periodo,
      estado: estado ?? this.estado,
      empleadosTotal: empleadosTotal ?? this.empleadosTotal,
      fechaPago: fechaPago ?? this.fechaPago,
    );
  }
}
