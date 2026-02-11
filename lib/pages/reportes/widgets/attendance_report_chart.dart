import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../models/models.dart';
import '../../../providers/asistencia_provider.dart';
import '../../../theme/theme.dart';

/// Widget que muestra gráfico de asistencia por área
class AttendanceReportChart extends StatelessWidget {
  final DateTime? fechaInicio;
  final DateTime? fechaFin;

  const AttendanceReportChart({
    super.key,
    this.fechaInicio,
    this.fechaFin,
  });

  List<_AsistenciaAreaData> _procesarDatos(
    List<Asistencia> asistencias,
    List<Area> areas,
  ) {
    // Agrupar asistencias por área
    final Map<String, Map<String, int>> porArea = {};

    for (final area in areas) {
      porArea[area.nombre] = {
        'presente': 0,
        'tarde': 0,
        'falta': 0,
        'justificada': 0,
      };
    }

    for (final asistencia in asistencias) {
      // Obtener área del empleado (simulado - usar nombre de área genérica)
      final area = areas.isNotEmpty ? areas[0].nombre : 'General';
      final tipo = asistencia.tipo;

      if (porArea.containsKey(area)) {
        if (porArea[area]!.containsKey(tipo)) {
          porArea[area]![tipo] = (porArea[area]![tipo] ?? 0) + 1;
        }
      }
    }

    // Convertir a datos de gráfico
    final List<_AsistenciaAreaData> datos = [];
    porArea.forEach((area, conteos) {
      final total = conteos.values.fold<int>(0, (a, b) => a + b);
      if (total > 0) {
        datos.add(_AsistenciaAreaData(
          area: area,
          presente: conteos['presente'] ?? 0,
          tarde: conteos['tarde'] ?? 0,
          falta: conteos['falta'] ?? 0,
          justificada: conteos['justificada'] ?? 0,
        ));
      }
    });

    return datos;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final asistenciaProvider = context.watch<AsistenciaProvider>();

    // TODO: Obtener áreas del provider correspondiente
    final areas = <Area>[
      Area(
          id: '1',
          nombre: 'Tecnología e Innovación',
          responsable: 'Juan García',
          empleadosCount: 15),
      Area(
          id: '2',
          nombre: 'Recursos Humanos',
          responsable: 'María López',
          empleadosCount: 8),
      Area(
          id: '3',
          nombre: 'Ventas y Comercial',
          responsable: 'Carlos Rodríguez',
          empleadosCount: 12),
      Area(
          id: '4',
          nombre: 'Operaciones',
          responsable: 'Ana Martínez',
          empleadosCount: 10),
    ];

    final asistencias = asistenciaProvider.obtenerAsistencias();
    final datos = _procesarDatos(asistencias, areas);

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
            'No hay datos de asistencia para mostrar',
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
            'Asistencia por Área',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: theme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Registro de asistencia, retardos y faltas por departamento',
            style: GoogleFonts.inter(
              fontSize: 12,
              color: theme.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
          // Gráfico de barras apiladas
          SfCartesianChart(
            key: const ValueKey('attendance-report-chart'),
            primaryXAxis: CategoryAxis(
              majorGridLines: const MajorGridLines(width: 0),
              labelStyle: TextStyle(
                color: theme.textSecondary,
                fontSize: 11,
              ),
            ),
            primaryYAxis: NumericAxis(
              labelStyle: TextStyle(
                color: theme.textSecondary,
                fontSize: 11,
              ),
              majorGridLines: MajorGridLines(
                color: theme.border.withOpacity(0.3),
              ),
            ),
            tooltipBehavior: TooltipBehavior(enable: true),
            series: [
              StackedBarSeries<_AsistenciaAreaData, String>(
                dataSource: datos,
                xValueMapper: (_AsistenciaAreaData data, _) => data.area,
                yValueMapper: (_AsistenciaAreaData data, _) =>
                    data.presente.toDouble(),
                name: 'Presente',
                color: theme.success,
                animationDuration: 0,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(4),
                ),
              ),
              StackedBarSeries<_AsistenciaAreaData, String>(
                dataSource: datos,
                xValueMapper: (_AsistenciaAreaData data, _) => data.area,
                yValueMapper: (_AsistenciaAreaData data, _) => data.tarde,
                name: 'Tarde',
                color: theme.warning,
                animationDuration: 0,
              ),
              StackedBarSeries<_AsistenciaAreaData, String>(
                dataSource: datos,
                xValueMapper: (_AsistenciaAreaData data, _) => data.area,
                yValueMapper: (_AsistenciaAreaData data, _) => data.falta,
                name: 'Falta',
                color: theme.error,
                animationDuration: 0,
              ),
              StackedBarSeries<_AsistenciaAreaData, String>(
                dataSource: datos,
                xValueMapper: (_AsistenciaAreaData data, _) => data.area,
                yValueMapper: (_AsistenciaAreaData data, _) => data.justificada,
                name: 'Justificada',
                color: theme.neutral,
                animationDuration: 0,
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
          // Leyenda detallada
          Container(
            decoration: BoxDecoration(
              color: theme.background,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: theme.border),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: _buildLegendItem(
                    theme,
                    theme.success,
                    'Presente',
                    'Asistencia regular',
                  ),
                ),
                Expanded(
                  child: _buildLegendItem(
                    theme,
                    theme.warning,
                    'Tarde',
                    'Retardo justificado',
                  ),
                ),
                Expanded(
                  child: _buildLegendItem(
                    theme,
                    theme.error,
                    'Falta',
                    'Ausencia no justificada',
                  ),
                ),
                Expanded(
                  child: _buildLegendItem(
                    theme,
                    theme.neutral,
                    'Justificada',
                    'Ausencia justificada',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(
    AppTheme theme,
    Color color,
    String titulo,
    String descripcion,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              titulo,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: theme.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          descripcion,
          style: GoogleFonts.inter(
            fontSize: 10,
            color: theme.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _AsistenciaAreaData {
  final String area;
  final int presente;
  final int tarde;
  final int falta;
  final int justificada;

  _AsistenciaAreaData({
    required this.area,
    required this.presente,
    required this.tarde,
    required this.falta,
    required this.justificada,
  });
}
