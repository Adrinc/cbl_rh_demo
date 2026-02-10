import 'package:flutter/material.dart';
import '../../widgets/header/page_header.dart';
import '../../theme/theme.dart';

/// Página Reclutamiento
/// Gestión de vacantes y candidatos
class ReclutamientoPage extends StatelessWidget {
  const ReclutamientoPage({super.key});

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
            titulo: 'Reclutamiento',
            subtitulo: 'Gestión de vacantes y proceso de selección',
            breadcrumbs: ['Inicio', 'Reclutamiento'],
          ),
          Expanded(
            child: Center(
              child: Text(
                '🚧 Reclutamiento en construcción',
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
