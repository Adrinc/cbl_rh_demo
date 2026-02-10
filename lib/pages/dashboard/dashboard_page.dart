import 'package:flutter/material.dart';
import '../../widgets/header/page_header.dart';
import '../../theme/theme.dart';
import 'widgets/kpi_cards.dart';
import 'widgets/attendance_chart.dart';
import 'widgets/employee_status_chart.dart';
import 'widgets/alerts_widget.dart';

/// Página Dashboard RRHH
/// Muestra KPIs, gráficos y resumen ejecutivo de RRHH
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width <= 768;
    final isTablet = MediaQuery.of(context).size.width > 768 &&
        MediaQuery.of(context).size.width <= 1024;

    return Scaffold(
      backgroundColor: theme.background,
      appBar: isMobile
          ? AppBar(
              backgroundColor: theme.surface,
              elevation: 0,
              iconTheme: IconThemeData(color: theme.textPrimary),
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PageHeader(
              titulo: 'Dashboard RRHH',
              subtitulo: 'Vista general del equipo y métricas clave',
              breadcrumbs: ['Inicio', 'Dashboard'],
            ),
            // KPI Cards
            const KPICards(),
            // Gráficos - Responsivos
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 16 : 24,
                vertical: 8,
              ),
              child: isMobile
                  ? Column(
                      children: [
                        const AttendanceChart(),
                        const SizedBox(height: 16),
                        const EmployeeStatusChart(),
                      ],
                    )
                  : isTablet
                      ? Column(
                          children: [
                            const AttendanceChart(),
                            const SizedBox(height: 16),
                            const EmployeeStatusChart(),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 2,
                              child: const AttendanceChart(),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              flex: 1,
                              child: const EmployeeStatusChart(),
                            ),
                          ],
                        ),
            ),
            const SizedBox(height: 16),
            // Alerts
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 16 : 24,
                vertical: 8,
              ),
              child: const AlertsWidget(),
            ),
            SizedBox(height: isMobile ? 24 : 40),
          ],
        ),
      ),
    );
  }
}
