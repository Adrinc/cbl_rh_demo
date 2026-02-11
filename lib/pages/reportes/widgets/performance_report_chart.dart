import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../models/models.dart';
import '../../../providers/evaluacion_provider.dart';
import '../../../theme/theme.dart';

/// Widget que muestra gráfico de distribución de evaluaciones de desempeño
class PerformanceReportChart extends StatelessWidget {
  final DateTime? fechaInicio;
  final DateTime? fechaFin;

  const PerformanceReportChart({
    super.key,
    this.fechaInicio,
    this.fechaFin,
  });

  List<_RatingData> _procesarDatos(List<Evaluacion> evaluaciones) {
    // Contar evaluaciones por rango de calificación
    final Map<String, int> porRating = {
      'Insuficiente (1.0-1.9)': 0,
      'Deficiente (2.0-2.9)': 0,
      'Satisfactorio (3.0-3.9)': 0,
      'Bueno (4.0-4.9)': 0,
      'Excelente (5.0)': 0,
    };

    for (final evaluacion in evaluaciones) {
      if (evaluacion.promedioGeneral < 2.0) {
        porRating['Insuficiente (1.0-1.9)'] =
            (porRating['Insuficiente (1.0-1.9)'] ?? 0) + 1;
      } else if (evaluacion.promedioGeneral < 3.0) {
        porRating['Deficiente (2.0-2.9)'] =
            (porRating['Deficiente (2.0-2.9)'] ?? 0) + 1;
      } else if (evaluacion.promedioGeneral < 4.0) {
        porRating['Satisfactorio (3.0-3.9)'] =
            (porRating['Satisfactorio (3.0-3.9)'] ?? 0) + 1;
      } else if (evaluacion.promedioGeneral < 5.0) {
        porRating['Bueno (4.0-4.9)'] = (porRating['Bueno (4.0-4.9)'] ?? 0) + 1;
      } else {
        porRating['Excelente (5.0)'] = (porRating['Excelente (5.0)'] ?? 0) + 1;
      }
    }

    // Convertir a datos de gráfico
    final List<_RatingData> datos = [];
    final colors = [
      Color(0xFFEF4444), // Error - Insuficiente
      Color(0xFFF59E0B), // Warning - Deficiente
      Color(0xFFF1D5FF), // Neutral - Satisfactorio
      Color(0xFF10B981), // Success - Bueno
      Color(0xFF0EA5E9), // Cyan - Excelente
    ];

    var index = 0;
    porRating.forEach((rating, count) {
      if (count > 0) {
        datos.add(_RatingData(
          rating: rating,
          count: count,
          color: colors[index % colors.length],
        ));
      }
      index++;
    });

    return datos;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final evaluacionProvider = context.watch<EvaluacionProvider>();

    final evaluaciones = evaluacionProvider.obtenerEvaluaciones();
    final datos = _procesarDatos(evaluaciones);

    final totalEvaluaciones =
        datos.fold<int>(0, (sum, item) => sum + item.count);

    if (datos.isEmpty) {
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
        child: Center(
          child: Text(
            'No hay evaluaciones registradas',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: theme.textSecondary,
            ),
          ),
        ),
      );
    }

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
          // Título
          Text(
            'Distribución de Evaluaciones de Desempeño',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: theme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Agrupación de empleados por rango de calificación',
            style: GoogleFonts.inter(
              fontSize: 12,
              color: theme.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
          // Gráfico de donut
          SfCircularChart(
            key: const ValueKey('performance-chart-widget'),
            tooltipBehavior: TooltipBehavior(enable: true),
            series: [
              DoughnutSeries<_RatingData, String>(
                dataSource: datos,
                xValueMapper: (_RatingData data, _) => data.rating,
                yValueMapper: (_RatingData data, _) => data.count,
                pointColorMapper: (_RatingData data, _) => data.color,
                animationDuration: 0,
                dataLabelSettings: DataLabelSettings(
                  isVisible: true,
                  labelPosition: ChartDataLabelPosition.outside,
                  textStyle: TextStyle(
                    color: theme.textPrimary,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            legend: Legend(
              isVisible: true,
              position: LegendPosition.bottom,
              textStyle: TextStyle(
                color: theme.textSecondary,
                fontSize: 11,
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Estadísticas
          Container(
            decoration: BoxDecoration(
              color: theme.background,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: theme.border),
            ),
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  theme,
                  Icons.people,
                  'Total Evaluadas',
                  '$totalEvaluaciones',
                  theme.primary,
                ),
                _buildStatItem(
                  theme,
                  Icons.trending_up,
                  'Promedio Gral.',
                  '3.8/5.0',
                  theme.accent,
                ),
                _buildStatItem(
                  theme,
                  Icons.star,
                  'Excelentes',
                  '${(datos.isNotEmpty && datos.last.rating.contains('Excelente') ? datos.last.count : 0)}',
                  theme.success,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    AppTheme theme,
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, size: 24, color: color),
        const SizedBox(height: 8),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: theme.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 11,
            color: theme.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _RatingData {
  final String rating;
  final int count;
  final Color color;

  _RatingData({
    required this.rating,
    required this.count,
    required this.color,
  });
}
