import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../widgets/header/page_header.dart';
import '../../theme/theme.dart';
import '../../providers/empleado_provider.dart';
import 'widgets/empleado_form.dart';
import 'widgets/empleado_pluto_grid.dart';
import 'widgets/empleado_mobile_card.dart';

/// Página Gestión de Empleados
/// CRUD completo de empleados, PlutoGrid en desktop, cards en mobile
class EmpleadosPage extends StatefulWidget {
  const EmpleadosPage({super.key});

  @override
  State<EmpleadosPage> createState() => _EmpleadosPageState();
}

class _EmpleadosPageState extends State<EmpleadosPage> {
  late TextEditingController searchController;
  String? estadoFiltro;
  String? areaFiltro;

  final estados = [
    'activo',
    'vacaciones',
    'incapacidad',
    'permiso',
    'evaluacion',
    'inactivo',
    'suspendido',
  ];

  final areas = [
    'Tecnología e Innovación',
    'Recursos Humanos',
    'Ventas y Comercial',
    'Operaciones',
    'Finanzas',
    'Marketing',
    'Soporte al Cliente',
  ];

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width <= 768;
    final empleadoProvider = context.watch<EmpleadoProvider>();

    // Filtrar empleados
    var filteredEmpleados = empleadoProvider.empleados;

    if (searchController.text.isNotEmpty) {
      final query = searchController.text.toLowerCase();
      filteredEmpleados = filteredEmpleados
          .where((e) =>
              '${e.nombre} ${e.apellido}'.toLowerCase().contains(query) ||
              e.puesto.toLowerCase().contains(query) ||
              e.area.toLowerCase().contains(query))
          .toList();
    }

    if (estadoFiltro != null) {
      filteredEmpleados =
          filteredEmpleados.where((e) => e.estado == estadoFiltro).toList();
    }

    if (areaFiltro != null) {
      filteredEmpleados =
          filteredEmpleados.where((e) => e.area == areaFiltro).toList();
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
              titulo: 'Gestión de Empleados',
              subtitulo: empleadoProvider.isLoading
                  ? 'Cargando...'
                  : 'Administración completa de personal',
              breadcrumbs: const ['Inicio', 'Empleados'],
              accionExtra: ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => EmpleadoForm(
                      onSuccess: () => setState(() {}),
                    ),
                  );
                },
                icon: const Icon(Icons.person_add),
                label: const Text('Nuevo Empleado'),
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
            // Barra de búsqueda y filtros
            Padding(
              padding: EdgeInsets.all(isMobile ? 16 : 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Búsqueda
                  TextField(
                    controller: searchController,
                    onChanged: (value) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Buscar por nombre, puesto o área...',
                      prefixIcon:
                          Icon(Icons.search, color: theme.textSecondary),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: theme.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: theme.primary, width: 2),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Filtros
                  if (!isMobile)
                    Row(
                      children: [
                        Expanded(
                          child: _buildFilterDropdown(
                            theme,
                            'Estado',
                            estadoFiltro,
                            estados
                                .map((e) => DropdownMenuItem<String>(
                                      value: e,
                                      child: Text(
                                        e[0].toUpperCase() + e.substring(1),
                                      ),
                                    ))
                                .toList(),
                            (value) => setState(() => estadoFiltro = value),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildFilterDropdown(
                            theme,
                            'Área',
                            areaFiltro,
                            areas
                                .map((a) => DropdownMenuItem<String>(
                                      value: a,
                                      child: Text(a),
                                    ))
                                .toList(),
                            (value) => setState(() => areaFiltro = value),
                          ),
                        ),
                        const SizedBox(width: 12),
                        if (estadoFiltro != null || areaFiltro != null)
                          ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                estadoFiltro = null;
                                areaFiltro = null;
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
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          SizedBox(
                            width: 140,
                            child: _buildFilterDropdown(
                              theme,
                              'Estado',
                              estadoFiltro,
                              estados
                                  .map((e) => DropdownMenuItem<String>(
                                        value: e,
                                        child: Text(e),
                                      ))
                                  .toList(),
                              (value) => setState(() => estadoFiltro = value),
                            ),
                          ),
                          const SizedBox(width: 12),
                          SizedBox(
                            width: 140,
                            child: _buildFilterDropdown(
                              theme,
                              'Área',
                              areaFiltro,
                              areas
                                  .map((a) => DropdownMenuItem<String>(
                                        value: a,
                                        child: Text(a,
                                            overflow: TextOverflow.ellipsis),
                                      ))
                                  .toList(),
                              (value) => setState(() => areaFiltro = value),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            // Contador con indicador de filtros
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24),
              child: Row(
                children: [
                  Text(
                    'Total: ${filteredEmpleados.length} empleado(s)',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: theme.textSecondary,
                    ),
                  ),
                  if (estadoFiltro != null ||
                      areaFiltro != null ||
                      searchController.text.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: theme.primary.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                        border:
                            Border.all(color: theme.primary.withOpacity(0.3)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.filter_alt,
                              size: 12, color: theme.primary),
                          const SizedBox(width: 4),
                          Text(
                            'Filtros activos',
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: theme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (filteredEmpleados.length !=
                      empleadoProvider.empleados.length) ...[
                    const SizedBox(width: 8),
                    Text(
                      'de ${empleadoProvider.empleados.length}',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: theme.textDisabled,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Contenido: PlutoGrid o Cards
            if (empleadoProvider.isLoading)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 60),
                  child: Column(
                    children: [
                      CircularProgressIndicator(color: theme.primary),
                      const SizedBox(height: 16),
                      Text(
                        'Cargando empleados...',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: theme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              Padding(
                padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24),
                child: isMobile
                    ? ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: filteredEmpleados.length,
                        itemBuilder: (context, index) => EmpleadoMobileCard(
                          empleado: filteredEmpleados[index],
                          onRefresh: () => setState(() {}),
                        ),
                      )
                    : filteredEmpleados.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 40),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.person_off,
                                    size: 64,
                                    color: theme.textDisabled,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'No se encontraron empleados',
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
                        : SizedBox(
                            height: MediaQuery.of(context).size.height - 400,
                            child: EmpleadoPlutoGrid(
                              key: ValueKey(
                                  '${estadoFiltro}_${areaFiltro}_${searchController.text}'),
                              empleados: filteredEmpleados,
                              onRefresh: () => setState(() {}),
                            ),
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
    String? value,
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
      items: [
        DropdownMenuItem<String>(
          value: null,
          child: Text('Todos los $label'),
        ),
        ...items,
      ],
      onChanged: onChanged,
    );
  }
}
