import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../widgets/header/page_header.dart';
import '../../theme/theme.dart';
import '../../providers/vacante_provider.dart';
import 'widgets/vacante_form.dart';
import 'widgets/vacante_card.dart';

/// Página Reclutamiento
/// Gestión de vacantes y proceso de selección
class ReclutamientoPage extends StatefulWidget {
  const ReclutamientoPage({super.key});

  @override
  State<ReclutamientoPage> createState() => _ReclutamientoPageState();
}

class _ReclutamientoPageState extends State<ReclutamientoPage> {
  String estadoFiltro = 'todas';
  String areaFiltro = 'todas';

  final areas = [
    'Tecnología e Innovación',
    'Recursos Humanos',
    'Ventas y Comercial',
    'Operaciones',
    'Finanzas',
    'Marketing',
    'Soporte al Cliente',
  ];

  final estados = ['abierta', 'en_proceso', 'cerrada', 'cancelada'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width <= 768;
    final vacanteProvider = context.watch<VacanteProvider>();

    // Filtrar vacantes
    var vacantesFiltradas = vacanteProvider.vacantes;

    if (estadoFiltro != 'todas') {
      vacantesFiltradas =
          vacantesFiltradas.where((v) => v.estado == estadoFiltro).toList();
    }

    if (areaFiltro != 'todas') {
      vacantesFiltradas =
          vacantesFiltradas.where((v) => v.area == areaFiltro).toList();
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
              titulo: 'Reclutamiento',
              subtitulo: 'Gestión de vacantes y proceso de selección',
              breadcrumbs: const ['Inicio', 'Reclutamiento'],
              accionExtra: ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => VacanteForm(
                      onSuccess: () => setState(() {}),
                    ),
                  );
                },
                icon: const Icon(Icons.add_circle),
                label: const Text('Nueva Vacante'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primary,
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
                            'Área',
                            areaFiltro,
                            ['todas', ...areas]
                                .map((a) => DropdownMenuItem<String>(
                                      value: a,
                                      child: Text(
                                          a == 'todas' ? 'Todas las Áreas' : a),
                                    ))
                                .toList(),
                            (value) =>
                                setState(() => areaFiltro = value ?? 'todas'),
                          ),
                        ),
                        if (estadoFiltro != 'todas' || areaFiltro != 'todas')
                          ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                estadoFiltro = 'todas';
                                areaFiltro = 'todas';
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
                              .map((e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ))
                              .toList(),
                          (value) =>
                              setState(() => estadoFiltro = value ?? 'todas'),
                        ),
                        _buildFilterDropdown(
                          theme,
                          'Área',
                          areaFiltro,
                          ['todas', ...areas]
                              .map((a) => DropdownMenuItem(
                                    value: a,
                                    child: Text(a),
                                  ))
                              .toList(),
                          (value) =>
                              setState(() => areaFiltro = value ?? 'todas'),
                        ),
                      ],
                    ),
                  const SizedBox(height: 16),
                  // Contador
                  Text(
                    'Total: ${vacantesFiltradas.length} vacante(s)',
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
              child: vacantesFiltradas.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 40),
                        child: Column(
                          children: [
                            Icon(
                              Icons.work_outline,
                              size: 64,
                              color: theme.textDisabled,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No hay vacantes',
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
                      itemCount: vacantesFiltradas.length,
                      itemBuilder: (context, index) => VacanteCard(
                        vacante: vacantesFiltradas[index],
                        onRefresh: () => setState(() {}),
                      ),
                    ),
            ),
            // Estadísticas generales
            if (vacanteProvider.vacantes.isNotEmpty)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 32),
                    Text(
                      'Resumen de Reclutamiento',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: theme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    GridView.count(
                      crossAxisCount: isMobile ? 2 : 4,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: 1.2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      children: [
                        _buildStatCard(
                          theme,
                          Icons.work,
                          'Vacantes Abiertas',
                          vacanteProvider.vacantes
                              .where((v) => v.estado == 'abierta')
                              .length
                              .toString(),
                          theme.success,
                        ),
                        _buildStatCard(
                          theme,
                          Icons.hourglass_bottom,
                          'En Proceso',
                          vacanteProvider.vacantes
                              .where((v) => v.estado == 'en_proceso')
                              .length
                              .toString(),
                          theme.primary,
                        ),
                        _buildStatCard(
                          theme,
                          Icons.people,
                          'Candidatos Totales',
                          vacanteProvider.vacantes
                              .fold<int>(
                                0,
                                (sum, v) => sum + v.candidatosTotal,
                              )
                              .toString(),
                          theme.accent,
                        ),
                        _buildStatCard(
                          theme,
                          Icons.lock,
                          'Vacantes Cerradas',
                          vacanteProvider.vacantes
                              .where((v) => v.estado == 'cerrada')
                              .length
                              .toString(),
                          theme.error,
                        ),
                      ],
                    ),
                  ],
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
      value: value,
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

  Widget _buildStatCard(
    AppTheme theme,
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24, color: color),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: theme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
