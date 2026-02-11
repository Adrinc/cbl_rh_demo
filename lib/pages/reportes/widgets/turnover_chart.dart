import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../providers/empleado_provider.dart';
import '../../../theme/theme.dart';

/// Widget que muestra gráfico de rotación de personal
class TurnoverChart extends StatelessWidget {
  final DateTime? fechaInicio;
  final DateTime? fechaFin;

  const TurnoverChart({
    super.key,
    this.fechaInicio,
    this.fechaFin,
  });

  List<_TurnoverData> _procesarDatos() {
    // Datos simulados de rotación por mes
    return [
      _TurnoverData(
        mes: 'Enero',
        empleadosTotal: 58,
        ingresos: 2,
        egresos: 1,
        tasaRotacion: 1.7,
      ),
      _TurnoverData(
        mes: 'Febrero',
        empleadosTotal: 59,
        ingresos: 3,
        egresos: 2,
        tasaRotacion: 3.4,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final empleadoProvider = context.watch<EmpleadoProvider>();

    final empleados = empleadoProvider.obtenerEmpleados();
    final activos = empleados.where((e) => e.estado == 'activo').length;
    final inactivos = empleados.where((e) => e.estado == 'inactivo').length;

    final datos = _procesarDatos();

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
            'Rotación de Personal',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: theme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Análisis de ingresos, egresos y tasa de rotación mensual',
            style: GoogleFonts.inter(
              fontSize: 12,
              color: theme.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
          // Gráfico de línea
          SfCartesianChart(
            key: const ValueKey('turnover-chart'),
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
              LineSeries<_TurnoverData, String>(
                dataSource: datos,
                xValueMapper: (_TurnoverData data, _) => data.mes,
                yValueMapper: (_TurnoverData data, _) => data.empleadosTotal,
                name: 'Personal Total',
                color: theme.primary,
                width: 2,
                animationDuration: 0,
                markerSettings: MarkerSettings(
                  isVisible: true,
                  color: theme.primary,
                  borderColor: theme.surface,
                  borderWidth: 2,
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
          // Panel de estadísticas
          Container(
            decoration: BoxDecoration(
              color: theme.background,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: theme.border),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Primer fila
                Row(
                  children: [
                    Expanded(
                      child: _buildMiniCard(
                        theme,
                        Icons.people,
                        'Personal Activo',
                        '$activos',
                        theme.success,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMiniCard(
                        theme,
                        Icons.person_off,
                        'Personal Inactivo',
                        '$inactivos',
                        theme.error,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Segunda fila
                Row(
                  children: [
                    Expanded(
                      child: _buildMiniCard(
                        theme,
                        Icons.trending_down,
                        'Tasa Rotación Avg',
                        '2.5%',
                        theme.warning,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMiniCard(
                        theme,
                        Icons.trending_up,
                        'Retención Anual',
                        '97.5%',
                        theme.success,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Mensaje informativo
          Container(
            decoration: BoxDecoration(
              color: theme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: theme.primary.withOpacity(0.3),
              ),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  size: 18,
                  color: theme.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'La tasa baja de rotación indica alta retención de talento y estabilidad organizacional',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: theme.textSecondary,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniCard(
    AppTheme theme,
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.border),
      ),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    color: theme.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _TurnoverData {
  final String mes;
  final int empleadosTotal;
  final int ingresos;
  final int egresos;
  final double tasaRotacion;

  _TurnoverData({
    required this.mes,
    required this.empleadosTotal,
    required this.ingresos,
    required this.egresos,
    required this.tasaRotacion,
  });
}
