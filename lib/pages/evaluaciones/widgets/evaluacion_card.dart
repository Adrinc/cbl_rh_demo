import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/models.dart';
import '../../../providers/evaluacion_provider.dart';
import '../../../theme/theme.dart';
import 'evaluacion_form.dart';

/// Tarjeta visual para mostrar una evaluación
class EvaluacionCard extends StatelessWidget {
  final Evaluacion evaluacion;
  final Empleado empleado;
  final VoidCallback? onRefresh;

  const EvaluacionCard({
    super.key,
    required this.evaluacion,
    required this.empleado,
    this.onRefresh,
  });

  Color _getEstadoColor(String estado, AppTheme theme) {
    switch (estado.toLowerCase()) {
      case 'completada':
        return theme.success;
      case 'pendiente':
        return theme.warning;
      case 'programada':
        return theme.primary;
      default:
        return theme.neutral;
    }
  }

  IconData _getEstadoIcon(String estado) {
    switch (estado.toLowerCase()) {
      case 'completada':
        return Icons.check_circle;
      case 'pendiente':
        return Icons.schedule;
      case 'programada':
        return Icons.calendar_today;
      default:
        return Icons.help_outline;
    }
  }

  String _formatearFecha(DateTime fecha) {
    final meses = [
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
      'Diciembre',
    ];
    return '${fecha.day} de ${meses[fecha.month - 1]} del ${fecha.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final estadoColor = _getEstadoColor(evaluacion.estado, theme);

    return Container(
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: theme.textPrimary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header con empleado e info
          Container(
            color: estadoColor.withOpacity(0.1),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nombre del empleado
                Text(
                  '${empleado.nombre} ${empleado.apellido}',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: theme.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                // Puesto
                Text(
                  empleado.puesto,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: theme.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                // Badge de estado y fecha
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Estado
                    Container(
                      decoration: BoxDecoration(
                        color: estadoColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _getEstadoIcon(evaluacion.estado),
                            size: 14,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            evaluacion.estado[0].toUpperCase() +
                                evaluacion.estado.substring(1),
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Fecha
                    Text(
                      _formatearFecha(evaluacion.fecha),
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: theme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Contenido
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Calificación promedio
                Container(
                  decoration: BoxDecoration(
                    color: theme.accent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: theme.accent.withOpacity(0.3),
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.star,
                        size: 24,
                        color: theme.accent,
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Calificación General',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: theme.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${evaluacion.promedioGeneral.toStringAsFixed(1)}/5',
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: theme.accent,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      // Estrellas visuales
                      Row(
                        children: List.generate(5, (index) {
                          return Icon(
                            index < evaluacion.promedioGeneral.round()
                                ? Icons.star
                                : Icons.star_outline,
                            size: 16,
                            color: theme.accent,
                          );
                        }),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Evaluador
                Row(
                  children: [
                    Icon(
                      Icons.person,
                      size: 16,
                      color: theme.textSecondary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Evaluador: ',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: theme.textSecondary,
                      ),
                    ),
                    Text(
                      evaluacion.evaluador,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: theme.textPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Comentarios
                if (evaluacion.comentario.isNotEmpty)
                  Container(
                    decoration: BoxDecoration(
                      color: theme.background,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: theme.border),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Comentarios',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: theme.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          evaluacion.comentario,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: theme.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 12),
                // Plan de mejora si existe
                if (evaluacion.planMejora != null &&
                    evaluacion.planMejora!.isNotEmpty)
                  Container(
                    decoration: BoxDecoration(
                      color: theme.warning.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: theme.warning.withOpacity(0.3),
                      ),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.trending_up,
                              size: 14,
                              color: theme.warning,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Plan de Mejora',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: theme.warning,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          evaluacion.planMejora!,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: theme.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          // Footer con acciones
          Container(
            decoration: BoxDecoration(
              color: theme.background,
              border: Border(top: BorderSide(color: theme.border)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Competencias
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 6,
                      children: evaluacion.competencias.entries.map((entry) {
                        return Container(
                          decoration: BoxDecoration(
                            color: theme.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: theme.primary.withOpacity(0.3),
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: Text(
                            '${entry.key.replaceAll('_', ' ')}: ${entry.value}',
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: theme.primary,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Botón editar
                IconButton(
                  icon: Icon(Icons.edit, color: theme.primary, size: 18),
                  tooltip: 'Editar',
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => EvaluacionForm(
                        evaluacion: evaluacion,
                        onSuccess: () => onRefresh?.call(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
