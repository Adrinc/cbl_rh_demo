import 'package:flutter/material.dart';
import '../../widgets/header/page_header.dart';
import '../../theme/theme.dart';

/// Página Configuración
/// Parámetros del sistema RRHH
class ConfiguracionPage extends StatelessWidget {
  const ConfiguracionPage({super.key});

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
            titulo: 'Configuración',
            subtitulo: 'Parámetros y ajustes del sistema',
            breadcrumbs: ['Inicio', 'Configuración'],
          ),
          Expanded(
            child: Center(
              child: Text(
                '🚧 Configuración en construcción',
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
