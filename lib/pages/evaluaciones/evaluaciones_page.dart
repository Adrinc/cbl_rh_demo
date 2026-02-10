import 'package:flutter/material.dart';
import '../../widgets/header/page_header.dart';
import '../../theme/theme.dart';

/// Página Evaluaciones de Desempeño
/// Sistema de evaluación y seguimiento del rendimiento
class EvaluacionesPage extends StatelessWidget {
  const EvaluacionesPage({super.key});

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
            titulo: 'Evaluaciones de Desempeño',
            subtitulo: 'Seguimiento y valoración del rendimiento',
            breadcrumbs: ['Inicio', 'Evaluaciones'],
          ),
          Expanded(
            child: Center(
              child: Text(
                '🚧 Evaluaciones en construcción',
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
