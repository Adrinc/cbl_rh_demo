import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/theme.dart';

/// Widget de badge para mostrar estados con color e icono
/// Usado para estados de empleados, asistencias, evaluaciones, candidatos
class StatusBadge extends StatelessWidget {
  final String texto;
  final Color color;
  final IconData? icono;
  final bool showIcon;
  final EdgeInsets? padding;

  const StatusBadge({
    super.key,
    required this.texto,
    required this.color,
    this.icono,
    this.showIcon = true,
    this.padding,
  });

  /// Constructor para estado de empleado
  factory StatusBadge.empleado(String estado) {
    Color color;
    IconData icon;

    switch (estado.toLowerCase()) {
      case 'activo':
        color = const Color(0xFF10B981); // success
        icon = Icons.check_circle;
        break;
      case 'vacaciones':
        color = const Color(0xFF1E40AF); // primary
        icon = Icons.beach_access;
        break;
      case 'evaluacion':
        color = const Color(0xFF8B5CF6); // accent
        icon = Icons.star;
        break;
      case 'permiso':
        color = const Color(0xFFF59E0B); // warning
        icon = Icons.event_note;
        break;
      case 'incapacidad':
        color = const Color(0xFFF59E0B); // warning
        icon = Icons.local_hospital;
        break;
      case 'inactivo':
      case 'suspendido':
        color = const Color(0xFFEF4444); // error
        icon = Icons.cancel;
        break;
      default:
        color = const Color(0xFF64748B); // neutral
        icon = Icons.help_outline;
    }

    return StatusBadge(
      texto: estado.toUpperCase(),
      color: color,
      icono: icon,
    );
  }

  /// Constructor para tipo de asistencia
  factory StatusBadge.asistencia(String tipo) {
    Color color;
    IconData icon;

    switch (tipo.toLowerCase()) {
      case 'presente':
        color = const Color(0xFF10B981); // success
        icon = Icons.check_circle;
        break;
      case 'tarde':
        color = const Color(0xFFF59E0B); // warning
        icon = Icons.access_time;
        break;
      case 'falta':
        color = const Color(0xFFEF4444); // error
        icon = Icons.cancel;
        break;
      case 'justificada':
        color = const Color(0xFF1E40AF); // primary
        icon = Icons.event_available;
        break;
      case 'vacaciones':
        color = const Color(0xFF8B5CF6); // accent
        icon = Icons.beach_access;
        break;
      case 'incapacidad':
        color = const Color(0xFFF59E0B); // warning
        icon = Icons.local_hospital;
        break;
      default:
        color = const Color(0xFF64748B); // neutral
        icon = Icons.help_outline;
    }

    return StatusBadge(
      texto: tipo.toUpperCase(),
      color: color,
      icono: icon,
    );
  }

  /// Constructor para estado de evaluación
  factory StatusBadge.evaluacion(String estado) {
    Color color;
    IconData icon;

    switch (estado.toLowerCase()) {
      case 'completada':
        color = const Color(0xFF10B981); // success
        icon = Icons.check_circle;
        break;
      case 'pendiente':
        color = const Color(0xFFF59E0B); // warning
        icon = Icons.pending;
        break;
      case 'programada':
        color = const Color(0xFF1E40AF); // primary
        icon = Icons.calendar_today;
        break;
      default:
        color = const Color(0xFF64748B); // neutral
        icon = Icons.help_outline;
    }

    return StatusBadge(
      texto: estado.toUpperCase(),
      color: color,
      icono: icon,
    );
  }

  /// Constructor para estado de vacante
  factory StatusBadge.vacante(String estado) {
    Color color;
    IconData icon;

    switch (estado.toLowerCase()) {
      case 'abierta':
        color = const Color(0xFF10B981); // success
        icon = Icons.work;
        break;
      case 'en_proceso':
        color = const Color(0xFF1E40AF); // primary
        icon = Icons.hourglass_empty;
        break;
      case 'cerrada':
        color = const Color(0xFF64748B); // neutral
        icon = Icons.lock;
        break;
      case 'cancelada':
        color = const Color(0xFFEF4444); // error
        icon = Icons.cancel;
        break;
      default:
        color = const Color(0xFF64748B); // neutral
        icon = Icons.help_outline;
    }

    return StatusBadge(
      texto: estado.toUpperCase(),
      color: color,
      icono: icon,
    );
  }

  /// Constructor para estado de candidato
  factory StatusBadge.candidato(String estado) {
    Color color;
    IconData icon;

    switch (estado.toLowerCase()) {
      case 'revision':
        color = const Color(0xFF64748B); // neutral
        icon = Icons.visibility;
        break;
      case 'entrevista_agendada':
        color = const Color(0xFF1E40AF); // primary
        icon = Icons.event;
        break;
      case 'entrevista_completada':
        color = const Color(0xFF8B5CF6); // accent
        icon = Icons.event_available;
        break;
      case 'oferta_enviada':
        color = const Color(0xFFF59E0B); // warning
        icon = Icons.send;
        break;
      case 'contratado':
        color = const Color(0xFF10B981); // success
        icon = Icons.check_circle;
        break;
      case 'rechazado':
        color = const Color(0xFFEF4444); // error
        icon = Icons.cancel;
        break;
      default:
        color = const Color(0xFF64748B); // neutral
        icon = Icons.help_outline;
    }

    return StatusBadge(
      texto: estado.toUpperCase().replaceAll('_', ' '),
      color: color,
      icono: icon,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showIcon && icono != null) ...[
            Icon(icono, size: 14, color: color),
            const SizedBox(width: 6),
          ],
          Text(
            texto,
            style: GoogleFonts.inter(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
