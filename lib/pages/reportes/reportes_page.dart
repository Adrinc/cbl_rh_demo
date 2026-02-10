import 'package:flutter/material.dart';
import '../../widgets/header/page_header.dart';
import '../../theme/theme.dart';

/// Página Reportes
/// Analytics, estadísticas y reportes de RRHH
class ReportesPage extends StatelessWidget {
  const ReportesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width <= 768;

    return Scaffold(
      backgroundColor: theme.background,
      appBar: isMobile
          ? AppBar(
              backgroundColor: theme.surface,
              elevation: 0,
              iconTheme: IconThemeData(color: theme.textPrimary),
            )
          : null,
      body: Column(
        children: [
          const PageHeader(
            titulo: 'Reportes y Análisis',
            subtitulo: 'Estadísticas e insights de recursos humanos',
            breadcrumbs: ['Inicio', 'Reportes'],
          ),
          Expanded(
            child: Center(
              child: Text(
                '🚧 Reportes en construcción',
                style: TextStyle(
                  fontSize: 18,
                  color: theme.textSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
