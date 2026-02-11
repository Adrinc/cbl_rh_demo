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

    return SingleChildScrollView(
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
                // Búsqueda mejorada
                Container(
                  decoration: BoxDecoration(
                    color: theme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: theme.border),
                    boxShadow: [
                      BoxShadow(
                        color: theme.textPrimary.withOpacity(0.03),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: searchController,
                    onChanged: (value) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Buscar por nombre, puesto o área...',
                      hintStyle: GoogleFonts.inter(
                        fontSize: 14,
                        color: theme.textDisabled,
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: searchController.text.isEmpty
                            ? theme.textSecondary
                            : theme.primary,
                        size: 22,
                      ),
                      suffixIcon: searchController.text.isNotEmpty
                          ? IconButton(
                              icon: Icon(
                                Icons.clear,
                                color: theme.textSecondary,
                                size: 20,
                              ),
                              onPressed: () {
                                searchController.clear();
                                setState(() {});
                              },
                            )
                          : null,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: theme.primary, width: 2),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Filtros
                if (!isMobile)
                  Row(
                    children: [
                      Expanded(
                        child: _buildEstadoFiltro(theme),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildAreaFiltro(theme),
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
                          icon: const Icon(Icons.clear, size: 18),
                          label: const Text('Limpiar'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.error.withOpacity(0.1),
                            foregroundColor: theme.error,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(
                                  color: theme.error.withOpacity(0.3)),
                            ),
                          ),
                        ),
                    ],
                  )
                else
                  // Móvil: Botón de filtros
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              _showFiltrosBottomSheet(context, theme),
                          icon: Icon(
                            Icons.filter_list,
                            color: (estadoFiltro != null || areaFiltro != null)
                                ? theme.primary
                                : theme.textSecondary,
                          ),
                          label: Text(
                            (estadoFiltro != null || areaFiltro != null)
                                ? 'Filtros activos'
                                : 'Filtrar resultados',
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              color:
                                  (estadoFiltro != null || areaFiltro != null)
                                      ? theme.primary
                                      : theme.textPrimary,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            side: BorderSide(
                              color:
                                  (estadoFiltro != null || areaFiltro != null)
                                      ? theme.primary
                                      : theme.border,
                              width:
                                  (estadoFiltro != null || areaFiltro != null)
                                      ? 2
                                      : 1,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor:
                                (estadoFiltro != null || areaFiltro != null)
                                    ? theme.primary.withOpacity(0.05)
                                    : theme.surface,
                          ),
                        ),
                      ),
                      if (estadoFiltro != null || areaFiltro != null) ...[
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              estadoFiltro = null;
                              areaFiltro = null;
                            });
                          },
                          icon: Icon(Icons.clear, color: theme.error),
                          style: IconButton.styleFrom(
                            backgroundColor: theme.error.withOpacity(0.1),
                            side:
                                BorderSide(color: theme.error.withOpacity(0.3)),
                          ),
                        ),
                      ],
                    ],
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
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.primary.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: theme.primary.withOpacity(0.3)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.filter_alt, size: 12, color: theme.primary),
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
                            onRefresh: () => setState(() {}),
                          ),
                        ),
            ),
          SizedBox(height: isMobile ? 24 : 40),
        ],
      ),
    );
  }

  Widget _buildEstadoFiltro(AppTheme theme) {
    Color getEstadoColor(String? estado) {
      if (estado == null) return theme.neutral;
      switch (estado) {
        case 'activo':
          return theme.success;
        case 'vacaciones':
          return theme.primary;
        case 'evaluacion':
          return theme.accent;
        case 'inactivo':
        case 'suspendido':
          return theme.error;
        default:
          return theme.warning;
      }
    }

    IconData getEstadoIcon(String? estado) {
      if (estado == null) return Icons.filter_list;
      switch (estado) {
        case 'activo':
          return Icons.check_circle;
        case 'vacaciones':
          return Icons.beach_access;
        case 'evaluacion':
          return Icons.star;
        case 'inactivo':
        case 'suspendido':
          return Icons.cancel;
        default:
          return Icons.info;
      }
    }

    final color = getEstadoColor(estadoFiltro);
    final icon = getEstadoIcon(estadoFiltro);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Estado',
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: theme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => _showEstadoDialog(context, theme),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: theme.border),
              borderRadius: BorderRadius.circular(8),
              color: theme.surface,
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(icon, size: 18, color: color),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    estadoFiltro == null
                        ? 'Todos los Estados'
                        : estadoFiltro![0].toUpperCase() +
                            estadoFiltro!.substring(1),
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: theme.textPrimary,
                    ),
                  ),
                ),
                Icon(Icons.arrow_drop_down, color: theme.primary, size: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showEstadoDialog(BuildContext context, AppTheme theme) {
    final estadosOpciones = [
      {'value': null, 'label': 'Todos los Estados', 'icon': Icons.filter_list},
      {'value': 'activo', 'label': 'Activo', 'icon': Icons.check_circle},
      {
        'value': 'vacaciones',
        'label': 'Vacaciones',
        'icon': Icons.beach_access
      },
      {
        'value': 'incapacidad',
        'label': 'Incapacidad',
        'icon': Icons.local_hospital
      },
      {'value': 'permiso', 'label': 'Permiso', 'icon': Icons.event},
      {'value': 'evaluacion', 'label': 'Evaluación', 'icon': Icons.star},
      {'value': 'inactivo', 'label': 'Inactivo', 'icon': Icons.cancel},
      {'value': 'suspendido', 'label': 'Suspendido', 'icon': Icons.block},
    ];

    Color getEstadoColor(String? estado) {
      if (estado == null) return theme.neutral;
      switch (estado) {
        case 'activo':
          return theme.success;
        case 'vacaciones':
          return theme.primary;
        case 'evaluacion':
          return theme.accent;
        case 'inactivo':
        case 'suspendido':
          return theme.error;
        default:
          return theme.warning;
      }
    }

    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: theme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          width: 450,
          constraints: const BoxConstraints(maxHeight: 500),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: theme.background,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.filter_alt, color: theme.primary, size: 24),
                    const SizedBox(width: 12),
                    Text(
                      'Filtrar por Estado',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: theme.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(Icons.close, color: theme.textSecondary),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ),
              // Lista de estados
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: estadosOpciones.length,
                  separatorBuilder: (context, index) => Divider(
                    height: 1,
                    color: theme.border,
                  ),
                  itemBuilder: (context, index) {
                    final opcion = estadosOpciones[index];
                    final isSelected = estadoFiltro == opcion['value'];
                    final color = getEstadoColor(opcion['value'] as String?);

                    return ListTile(
                      selected: isSelected,
                      selectedTileColor: theme.primary.withOpacity(0.1),
                      onTap: () {
                        setState(() {
                          estadoFiltro = opcion['value'] as String?;
                        });
                        Navigator.of(context).pop();
                      },
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          opcion['icon'] as IconData,
                          size: 24,
                          color: color,
                        ),
                      ),
                      title: Text(
                        opcion['label'] as String,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w500,
                          color: theme.textPrimary,
                        ),
                      ),
                      trailing: isSelected
                          ? Icon(
                              Icons.check_circle,
                              color: theme.primary,
                              size: 20,
                            )
                          : null,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAreaFiltro(AppTheme theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Área',
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: theme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => _showAreaDialog(context, theme),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: theme.border),
              borderRadius: BorderRadius.circular(8),
              color: theme.surface,
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: theme.primary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(Icons.business, size: 18, color: theme.primary),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    areaFiltro ?? 'Todas las Áreas',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: theme.textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(Icons.arrow_drop_down, color: theme.primary, size: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showAreaDialog(BuildContext context, AppTheme theme) {
    final areasConIconos = [
      {'value': null, 'label': 'Todas las Áreas', 'icon': Icons.filter_list},
      {
        'value': 'Tecnología e Innovación',
        'label': 'Tecnología e Innovación',
        'icon': Icons.computer
      },
      {
        'value': 'Recursos Humanos',
        'label': 'Recursos Humanos',
        'icon': Icons.people
      },
      {
        'value': 'Ventas y Comercial',
        'label': 'Ventas y Comercial',
        'icon': Icons.point_of_sale
      },
      {'value': 'Operaciones', 'label': 'Operaciones', 'icon': Icons.settings},
      {'value': 'Finanzas', 'label': 'Finanzas', 'icon': Icons.attach_money},
      {'value': 'Marketing', 'label': 'Marketing', 'icon': Icons.campaign},
      {
        'value': 'Soporte al Cliente',
        'label': 'Soporte al Cliente',
        'icon': Icons.support_agent
      },
    ];

    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: theme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          width: 450,
          constraints: const BoxConstraints(maxHeight: 500),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: theme.background,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.business, color: theme.primary, size: 24),
                    const SizedBox(width: 12),
                    Text(
                      'Filtrar por Área',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: theme.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(Icons.close, color: theme.textSecondary),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ),
              // Lista de áreas
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: areasConIconos.length,
                  separatorBuilder: (context, index) => Divider(
                    height: 1,
                    color: theme.border,
                  ),
                  itemBuilder: (context, index) {
                    final opcion = areasConIconos[index];
                    final isSelected = areaFiltro == opcion['value'];

                    return ListTile(
                      selected: isSelected,
                      selectedTileColor: theme.primary.withOpacity(0.1),
                      onTap: () {
                        setState(() {
                          areaFiltro = opcion['value'] as String?;
                        });
                        Navigator.of(context).pop();
                      },
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: theme.primary.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          opcion['icon'] as IconData,
                          size: 24,
                          color: theme.primary,
                        ),
                      ),
                      title: Text(
                        opcion['label'] as String,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w500,
                          color: theme.textPrimary,
                        ),
                      ),
                      trailing: isSelected
                          ? Icon(
                              Icons.check_circle,
                              color: theme.primary,
                              size: 20,
                            )
                          : null,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFiltrosBottomSheet(BuildContext context, AppTheme theme) {
    showModalBottomSheet(
      context: context,
      backgroundColor: theme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setBottomSheetState) {
          return Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    Icon(Icons.filter_list, color: theme.primary, size: 24),
                    const SizedBox(width: 12),
                    Text(
                      'Filtrar Empleados',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: theme.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.close, color: theme.textSecondary),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Estado
                Text(
                  'Estado',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: theme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildFilterChip(theme, null, 'Todos', estadoFiltro,
                        (value) {
                      setBottomSheetState(() => estadoFiltro = value);
                      setState(() {});
                    }),
                    ...estados.map((estado) => _buildFilterChip(
                          theme,
                          estado,
                          estado[0].toUpperCase() + estado.substring(1),
                          estadoFiltro,
                          (value) {
                            setBottomSheetState(() => estadoFiltro = value);
                            setState(() {});
                          },
                        )),
                  ],
                ),
                const SizedBox(height: 20),
                // Área
                Text(
                  'Área',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: theme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildFilterChip(theme, null, 'Todas', areaFiltro, (value) {
                      setBottomSheetState(() => areaFiltro = value);
                      setState(() {});
                    }),
                    ...areas.map((area) => _buildFilterChip(
                          theme,
                          area,
                          area,
                          areaFiltro,
                          (value) {
                            setBottomSheetState(() => areaFiltro = value);
                            setState(() {});
                          },
                        )),
                  ],
                ),
                const SizedBox(height: 20),
                // Botones
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setBottomSheetState(() {
                            estadoFiltro = null;
                            areaFiltro = null;
                          });
                          setState(() {
                            estadoFiltro = null;
                            areaFiltro = null;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(color: theme.border),
                        ),
                        child: Text(
                          'Limpiar',
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.primary,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: Text(
                          'Aplicar',
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilterChip(
    AppTheme theme,
    String? value,
    String label,
    String? currentValue,
    Function(String?) onTap,
  ) {
    final isSelected = currentValue == value;
    return InkWell(
      onTap: () => onTap(value),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? theme.primary : theme.background,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? theme.primary : theme.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? Colors.white : theme.textPrimary,
          ),
        ),
      ),
    );
  }
}
