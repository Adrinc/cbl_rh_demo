import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../providers/empleado_provider.dart';
import '../../../providers/asistencia_provider.dart';
import '../../../providers/evaluacion_provider.dart';
import '../../../theme/theme.dart';
import '../../../widgets/kpi_card.dart';

/// Widget que muestra los KPIs principales del dashboard
class KPICards extends StatelessWidget {
  const KPICards({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width <= 768;
    final isTablet = MediaQuery.of(context).size.width > 768 &&
        MediaQuery.of(context).size.width <= 1024;

    // Obtener providers
    final empleadoProvider = context.watch<EmpleadoProvider>();
    final asistenciaProvider = context.watch<AsistenciaProvider>();
    final evaluacionProvider = context.watch<EvaluacionProvider>();

    // Calcular KPIs
    final totalEmpleados = empleadoProvider.empleados.length;
    final empleadosActivos =
        empleadoProvider.empleados.where((e) => e.estado == 'activo').length;

    // Asistencia hoy (simulado - contar presentes de hoy)
    final hoy = DateTime.now();
    final asistenciaHoy = asistenciaProvider.asistencias
        .where((a) =>
            a.fecha.year == hoy.year &&
            a.fecha.month == hoy.month &&
            a.fecha.day == hoy.day &&
            a.tipo == 'presente')
        .length;

    // Faltas del mes actual
    final faltasDelMes = asistenciaProvider.asistencias
        .where((a) =>
            a.fecha.year == hoy.year &&
            a.fecha.month == hoy.month &&
            (a.tipo == 'falta' || a.tipo == 'tarde'))
        .length;

    // Evaluaciones pendientes
    final evaluacionesPendientes =
        evaluacionProvider.evaluacionesPendientes.length;

    // Certificaciones próximas a vencer (simulado)
    const certificacionesPendientes = 3;

    return Padding(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: GridView.count(
        crossAxisCount: isMobile
            ? 2
            : isTablet
                ? 3
                : 6,
        crossAxisSpacing: isMobile ? 12 : 16,
        mainAxisSpacing: isMobile ? 12 : 16,
        childAspectRatio: isMobile ? 1.1 : 1.3,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        children: [
          // Total Empleados
          KPICard(
            titulo: 'Total Empleados',
            valor: '$totalEmpleados',
            icono: Icons.people,
            color: theme.primary,
            subtitulo: 'Plantilla total',
          ),
          // Empleados Activos
          KPICard(
            titulo: 'Empleados Activos',
            valor: '$empleadosActivos',
            icono: Icons.check_circle,
            color: theme.success,
            subtitulo: 'En función',
            onTap: () {
              // TODO: Navegar a empleados filtrados por estado activo
            },
          ),
          // Asistencia Hoy
          KPICard(
            titulo: 'Asistencia Hoy',
            valor: '$asistenciaHoy',
            icono: Icons.event_available,
            color: theme.primary,
            subtitulo: 'Presentes',
          ),
          // Faltas del Mes
          KPICard(
            titulo: 'Faltas de Mes',
            valor: '$faltasDelMes',
            icono: Icons.event_busy,
            color: theme.warning,
            subtitulo: 'Faltas y retrasos',
            onTap: () {
              // TODO: Navegar a asistencia filtrada
            },
          ),
          // Evaluaciones Pendientes
          KPICard(
            titulo: 'Evaluaciones',
            valor: '$evaluacionesPendientes',
            icono: Icons.star_border,
            color: theme.accent,
            subtitulo: 'Pendientes',
            onTap: () {
              // TODO: Navegar a evaluaciones pendientes
            },
          ),
          // Certificaciones por Vencer
          KPICard(
            titulo: 'Certificaciones',
            valor: '$certificacionesPendientes',
            icono: Icons.card_membership,
            color: theme.error,
            subtitulo: 'Próximas a vencer',
          ),
        ],
      ),
    );
  }
}
