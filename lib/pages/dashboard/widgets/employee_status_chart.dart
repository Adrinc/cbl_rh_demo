import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../providers/empleado_provider.dart';
import '../../../theme/theme.dart';

/// Gráfico de dona mostrando distribución de estados de empleados
class EmployeeStatusChart extends StatelessWidget {
  const EmployeeStatusChart({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final empleadoProvider = context.watch<EmpleadoProvider>();
    final isMobile = MediaQuery.of(context).size.width <= 768;

    // Agrupar empleados por estado
    final empleados = empleadoProvider.empleados;
    final estadosMap = <String, int>{};

    for (var empleado in empleados) {
      final estado = empleado.estado;
      estadosMap[estado] = (estadosMap[estado] ?? 0) + 1;
    }

    // Convertir a datos para gráfico
    final chartData = estadosMap.entries
        .map((e) => EmpleadoEstadoData(
              estado: _getEstadoLabel(e.key),
              cantidad: e.value,
              color: _getEstadoColor(theme, e.key),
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
                Icons.pie_chart,
                color: theme.accent,
                size: 20,
              ),
              const SizedBox(width: 10),
              Text(
                'Distribución de Estados',
                style: GoogleFonts.inter(
                  fontSize: isMobile ? 14 : 16,
                  fontWeight: FontWeight.w600,
                  color: theme.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Gráfico
          SizedBox(
            height: isMobile ? 220 : 250,
            child: SfCircularChart(
              key: const ValueKey('status-chart-widget'),
              tooltipBehavior: TooltipBehavior(
                enable: true,
                format: 'point.x: point.y empleados',
              ),
              series: <CircularSeries>[
                DoughnutSeries<EmpleadoEstadoData, String>(
                  dataSource: chartData,
                  xValueMapper: (EmpleadoEstadoData data, _) => data.estado,
                  yValueMapper: (EmpleadoEstadoData data, _) => data.cantidad,
                  pointColorMapper: (EmpleadoEstadoData data, _) => data.color,
                  innerRadius: '60%',
                  animationDuration: 0,
                  dataLabelSettings: DataLabelSettings(
                    isVisible: true,
                    labelPosition: ChartDataLabelPosition.outside,
                    textStyle: TextStyle(
                      color: theme.textPrimary,
                      fontSize: isMobile ? 10 : 11,
                      fontWeight: FontWeight.w500,
                    ),
                    useSeriesColor: false,
                  ),
                  enableTooltip: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Leyenda detallada
          GridView.count(
            crossAxisCount: isMobile ? 2 : 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 3.5,
            mainAxisSpacing: 8,
            crossAxisSpacing: 12,
            children: chartData
                .map((data) => Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: data.color,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${data.estado} (${data.cantidad})',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: theme.textSecondary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  String _getEstadoLabel(String estado) {
    switch (estado.toLowerCase()) {
      case 'activo':
        return 'Activo';
      case 'vacaciones':
        return 'Vacaciones';
      case 'evaluacion':
        return 'En Evaluación';
      case 'permiso':
        return 'Permiso';
      case 'incapacidad':
        return 'Incapacidad';
      case 'inactivo':
        return 'Inactivo';
      case 'suspendido':
        return 'Suspendido';
      default:
        return estado;
    }
  }

  Color _getEstadoColor(AppTheme theme, String estado) {
    switch (estado.toLowerCase()) {
      case 'activo':
        return theme.success;
      case 'vacaciones':
        return theme.primary;
      case 'evaluacion':
        return theme.accent;
      case 'permiso':
        return theme.warning;
      case 'incapacidad':
        return theme.warning;
      case 'inactivo':
        return theme.error;
      case 'suspendido':
        return theme.error;
      default:
        return theme.neutral;
    }
  }
}

/// Clase auxiliar para datos de estado
class EmpleadoEstadoData {
  final String estado;
  final int cantidad;
  final Color color;

  EmpleadoEstadoData({
    required this.estado,
    required this.cantidad,
    required this.color,
  });
}
