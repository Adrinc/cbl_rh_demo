import 'package:flutter/material.dart';
import '../../widgets/header/page_header.dart';
import '../../theme/theme.dart';

/// Página Nómina y Pagos (sensible - vista resumida)
/// Información de nómina sin datos personales sensibles
class NominaPage extends StatelessWidget {
  const NominaPage({super.key});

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
            titulo: 'Nómina y Pagos',
            subtitulo: 'Gestión de compensación y beneficios',
            breadcrumbs: ['Inicio', 'Nómina'],
          ),
          Expanded(
            child: Center(
              child: Text(
                '🚧 Nómina en construcción',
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
