import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:intl/intl.dart';
import '../../../providers/asistencia_provider.dart';
import '../../../theme/theme.dart';

/// Gráfico de línea mostrando tendencia de asistencia
class AttendanceChart extends StatelessWidget {
  const AttendanceChart({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final asistenciaProvider = context.watch<AsistenciaProvider>();
    final isMobile = MediaQuery.of(context).size.width <= 768;

    // Agrupar asistencias por día (últimos 30 días)
    final asistencias = asistenciaProvider.asistencias;
    final hoy = DateTime.now();
    final hace30Dias = hoy.subtract(const Duration(days: 30));

    // Filtrar últimas 30 días
    final asistenciasUltimas30 = asistencias
        .where((a) => a.fecha.isAfter(hace30Dias) && a.fecha.isBefore(hoy))
        .toList();

    // Agrupar por día y contar presentes
    final Map<DateTime, int> datosAsistencia = {};
    for (var i = 0; i < 30; i++) {
      final fecha = DateTime(hoy.year, hoy.month, hoy.day - (30 - i));
      final presentesEseDia = asistenciasUltimas30
          .where((a) =>
              a.fecha.year == fecha.year &&
              a.fecha.month == fecha.month &&
              a.fecha.day == fecha.day &&
              a.tipo == 'presente')
          .length;
      datosAsistencia[fecha] = presentesEseDia;
    }

    // Convertir a lista para el gráfico
    final List<AsistenciaData> chartData = datosAsistencia.entries
        .map((entry) => AsistenciaData(
              fecha: entry.key,
              presentes: entry.value,
            ))
        .toList();

    return Container(
      padding: EdgeInsets.all(isMobile ? 12 : 20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título
          Row(
            children: [
              Icon(
                Icons.trending_up,
                color: theme.primary,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Tendencia de Asistencia',
                  style: GoogleFonts.inter(
                    fontSize: isMobile ? 14 : 16,
                    fontWeight: FontWeight.w600,
                    color: theme.textPrimary,
                  ),
                ),
              ),
              Text(
                'Últimos 30 días',
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: theme.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Gráfico
          SizedBox(
            height: isMobile ? 200 : 240,
            child: SfCartesianChart(
              key: const ValueKey('attendance-chart-widget'),
              plotAreaBorderWidth: 0,
              primaryXAxis: DateTimeAxis(
                majorGridLines: const MajorGridLines(width: 0),
                labelStyle: TextStyle(
                  color: theme.textSecondary,
                  fontSize: 10,
                ),
                dateFormat: DateFormat('d/M'),
              ),
              primaryYAxis: NumericAxis(
                labelStyle: TextStyle(
                  color: theme.textSecondary,
                  fontSize: 10,
                ),
                majorGridLines: MajorGridLines(
                  color: theme.border.withOpacity(0.3),
                ),
                axisLine: AxisLine(color: theme.border),
              ),
              series: <CartesianSeries>[
                LineSeries<AsistenciaData, DateTime>(
                  dataSource: chartData,
                  xValueMapper: (AsistenciaData data, _) => data.fecha,
                  yValueMapper: (AsistenciaData data, _) => data.presentes,
                  color: theme.primary,
                  width: 3,
                  animationDuration: 0,
                  markerSettings: MarkerSettings(
                    isVisible: true,
                    color: theme.primary,
                    borderColor: theme.surface,
                    borderWidth: 2,
                    height: 8,
                    width: 8,
                  ),
                  dataLabelSettings: const DataLabelSettings(
                    isVisible: false,
                  ),
                ),
              ],
              tooltipBehavior: TooltipBehavior(
                enable: true,
                format: 'point.x: point.y presentes',
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Leyenda
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: theme.primary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Empleados presentes',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: theme.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Clase auxiliar para datos de asistencia
class AsistenciaData {
  final DateTime fecha;
  final int presentes;

  AsistenciaData({
    required this.fecha,
    required this.presentes,
  });
}
