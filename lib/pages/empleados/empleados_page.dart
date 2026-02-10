import 'package:flutter/material.dart';
import '../../widgets/header/page_header.dart';
import '../../theme/theme.dart';

/// Página Gestión de Empleados
/// CRUD completo de empleados, PlutoGrid en desktop
class EmpleadosPage extends StatelessWidget {
  const EmpleadosPage({super.key});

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
            titulo: 'Gestión de Empleados',
            subtitulo: 'Administración completa de personal',
            breadcrumbs: ['Inicio', 'Empleados'],
          ),
          Expanded(
            child: Center(
              child: Text(
                '🚧 Gestión de Empleados en construcción',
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
