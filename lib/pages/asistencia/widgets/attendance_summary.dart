import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../providers/asistencia_provider.dart';
import '../../../theme/theme.dart';

/// Panel de resumen de estadísticas de asistencia
class AttendanceSummary extends StatelessWidget {
  final String empleadoId;
  final DateTime? mesSeleccionado;

  const AttendanceSummary({
    super.key,
    required this.empleadoId,
    this.mesSeleccionado,
  });

  // Obtener estadísticas del mes
  Map<String, int> _calcularEstadisticas(
    List asistencias,
    DateTime mes,
  ) {
    int presentes = 0;
    int tardes = 0;
    int faltas = 0;
    int justificadas = 0;
    int vacaciones = 0;
    int totalDias = 0;

    for (final asistencia in asistencias) {
      if (asistencia.fecha.month == mes.month &&
          asistencia.fecha.year == mes.year) {
        totalDias++;

        switch (asistencia.tipo.toLowerCase()) {
          case 'presente':
            presentes++;
            break;
          case 'tarde':
            tardes++;
            break;
          case 'falta':
            faltas++;
            break;
          case 'justificada':
            justificadas++;
            break;
          case 'vacaciones':
          case 'incapacidad':
            vacaciones++;
            break;
        }
      }
    }

    return {
      'presentes': presentes,
      'tardes': tardes,
      'faltas': faltas,
      'justificadas': justificadas,
      'vacaciones': vacaciones,
      'total': totalDias,
    };
  }

  double _calcularPuntualidad(Map<String, int> estadisticas) {
    final total = estadisticas['total'] ?? 0;
    if (total == 0) return 0;
    final presentes = estadisticas['presentes'] ?? 0;
    return (presentes / total) * 100;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final asistenciaProvider = context.watch<AsistenciaProvider>();
    final mes = mesSeleccionado ?? DateTime.now();

    // Obtener todas las asistencias del empleado
    final todasAsistencias =
        asistenciaProvider.obtenerAsistenciasEmpleado(empleadoId);

    // Calcular estadísticas
    final estadisticas = _calcularEstadisticas(todasAsistencias, mes);
    final puntualidad = _calcularPuntualidad(estadisticas);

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
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.bar_chart, color: theme.accent, size: 22),
              const SizedBox(width: 10),
              Text(
                'Resumen - ${_getNombreMes(mes.month)}',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: theme.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Grid de estadísticas
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.4,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            children: [
              _buildStatCard(
                theme,
                Icons.check_circle,
                'Presentes',
                '${estadisticas['presentes']}',
                theme.success,
              ),
              _buildStatCard(
                theme,
                Icons.schedule,
                'Llegadas Tarde',
                '${estadisticas['tardes']}',
                theme.warning,
              ),
              _buildStatCard(
                theme,
                Icons.cancel,
                'Faltas',
                '${estadisticas['faltas']}',
                theme.error,
              ),
              _buildStatCard(
                theme,
                Icons.verified,
                'Justificadas',
                '${estadisticas['justificadas']}',
                theme.primary,
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Indicador de puntualidad
          Container(
            decoration: BoxDecoration(
              color: theme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: theme.primary.withOpacity(0.3),
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Puntualidad del Mes',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: theme.textSecondary,
                      ),
                    ),
                    Text(
                      '${puntualidad.toStringAsFixed(1)}%',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color:
                            puntualidad >= 90 ? theme.success : theme.warning,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Barra de progreso
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: puntualidad / 100,
                    minHeight: 8,
                    backgroundColor: theme.border,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      puntualidad >= 90 ? theme.success : theme.warning,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Total de días registrados
          Container(
            decoration: BoxDecoration(
              color: theme.background,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: theme.border, width: 1),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total de días registrados',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: theme.textSecondary,
                  ),
                ),
                Text(
                  '${estadisticas['total']} días',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: theme.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    AppTheme theme,
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: color.withOpacity(0.4),
          width: 1.5,
        ),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 20,
              color: color,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: color,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: theme.textSecondary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  String _getNombreMes(int mes) {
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
      'Diciembre',
    ];
    return meses[mes - 1];
  }
}
