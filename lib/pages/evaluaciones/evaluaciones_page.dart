import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../widgets/header/page_header.dart';
import '../../theme/theme.dart';
import '../../providers/evaluacion_provider.dart';
import '../../providers/empleado_provider.dart';
import 'widgets/evaluacion_form.dart';
import 'widgets/evaluacion_card.dart';

/// Página Evaluaciones de Desempeño
/// Sistema de evaluación y seguimiento del rendimiento
class EvaluacionesPage extends StatefulWidget {
  const EvaluacionesPage({super.key});

  @override
  State<EvaluacionesPage> createState() => _EvaluacionesPageState();
}

class _EvaluacionesPageState extends State<EvaluacionesPage> {
  String estadoFiltro = 'todas';
  String empleadoFiltro = '';

  final estados = ['completada', 'pendiente', 'programada'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width <= 768;
    final evaluacionProvider = context.watch<EvaluacionProvider>();
    final empleadoProvider = context.watch<EmpleadoProvider>();
    final empleados = empleadoProvider.empleados;

    // Filtrar evaluaciones
    var evaluacionesFiltradas = evaluacionProvider.evaluaciones;

    if (estadoFiltro != 'todas') {
      evaluacionesFiltradas =
          evaluacionesFiltradas.where((e) => e.estado == estadoFiltro).toList();
    }

    if (empleadoFiltro.isNotEmpty) {
      evaluacionesFiltradas = evaluacionesFiltradas
          .where((e) => e.empleadoId.contains(empleadoFiltro))
          .toList();
    }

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
            PageHeader(
              titulo: 'Evaluaciones de Desempeño',
              subtitulo: 'Seguimiento integral del rendimiento',
              breadcrumbs: const ['Inicio', 'Evaluaciones'],
              accionExtra: ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => EvaluacionForm(
                      onSuccess: () => setState(() {}),
                    ),
                  );
                },
                icon: const Icon(Icons.add_circle),
                label: const Text('Nueva Evaluación'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.accent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
              ),
            ),
            // Filtros
            Padding(
              padding: EdgeInsets.all(isMobile ? 16 : 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isMobile)
                    Row(
                      spacing: 12,
                      children: [
                        Expanded(
                          child: _buildFilterDropdown(
                            theme,
                            'Estado',
                            estadoFiltro,
                            ['todas', ...estados]
                                .map((e) => DropdownMenuItem<String>(
                                      value: e,
                                      child: Text(
                                        e == 'todas'
                                            ? 'Todos los Estados'
                                            : e[0].toUpperCase() +
                                                e.substring(1),
                                      ),
                                    ))
                                .toList(),
                            (value) =>
                                setState(() => estadoFiltro = value ?? 'todas'),
                          ),
                        ),
                        Expanded(
                          child: _buildFilterDropdown(
                            theme,
                            'Empleado',
                            empleadoFiltro,
                            ['', ...empleados.map((e) => e.id)]
                                .map((id) => DropdownMenuItem<String>(
                                      value: id,
                                      child: id.isEmpty
                                          ? const Text('Todos los Empleados')
                                          : Text(
                                              '${empleados.firstWhere((e) => e.id == id).nombre} ${empleados.firstWhere((e) => e.id == id).apellido}',
                                            ),
                                    ))
                                .toList(),
                            (value) =>
                                setState(() => empleadoFiltro = value ?? ''),
                          ),
                        ),
                        if (estadoFiltro != 'todas' ||
                            empleadoFiltro.isNotEmpty)
                          ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                estadoFiltro = 'todas';
                                empleadoFiltro = '';
                              });
                            },
                            icon: const Icon(Icons.clear),
                            label: const Text('Limpiar'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: theme.border,
                              foregroundColor: theme.textPrimary,
                              elevation: 0,
                            ),
                          ),
                      ],
                    )
                  else
                    Column(
                      spacing: 12,
                      children: [
                        _buildFilterDropdown(
                          theme,
                          'Estado',
                          estadoFiltro,
                          ['todas', ...estados]
                              .map((e) => DropdownMenuItem<String>(
                                    value: e,
                                    child: Text(e),
                                  ))
                              .toList(),
                          (value) =>
                              setState(() => estadoFiltro = value ?? 'todas'),
                        ),
                        _buildFilterDropdown(
                          theme,
                          'Empleado',
                          empleadoFiltro,
                          ['', ...empleados.map((e) => e.id)]
                              .map((id) => DropdownMenuItem<String>(
                                    value: id,
                                    child: Text(id.isEmpty
                                        ? 'Todos'
                                        : empleados
                                            .firstWhere((e) => e.id == id)
                                            .nombre),
                                  ))
                              .toList(),
                          (value) =>
                              setState(() => empleadoFiltro = value ?? ''),
                        ),
                      ],
                    ),
                  const SizedBox(height: 16),
                  // Contador
                  Text(
                    'Total: ${evaluacionesFiltradas.length} evaluación(es)',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: theme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            // Contenido
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24),
              child: evaluacionesFiltradas.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 40),
                        child: Column(
                          children: [
                            Icon(
                              Icons.description_outlined,
                              size: 64,
                              color: theme.textDisabled,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No hay evaluaciones',
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: theme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: evaluacionesFiltradas.length,
                      itemBuilder: (context, index) {
                        final evaluacion = evaluacionesFiltradas[index];
                        final empleado = empleados.firstWhere(
                          (e) => e.id == evaluacion.empleadoId,
                          orElse: () => empleados.first,
                        );

                        return EvaluacionCard(
                          evaluacion: evaluacion,
                          empleado: empleado,
                          onRefresh: () => setState(() {}),
                        );
                      },
                    ),
            ),
            SizedBox(height: isMobile ? 24 : 40),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterDropdown(
    AppTheme theme,
    String label,
    String value,
    List<DropdownMenuItem<String>> items,
    Function(String?) onChanged,
  ) {
    return DropdownButtonFormField<String>(
      value: value.isEmpty ? items.first.value : value,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.border),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      items: items,
      onChanged: onChanged,
    );
  }
}
