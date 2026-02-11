import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../widgets/header/page_header.dart';
import '../../theme/theme.dart';
import '../../models/models.dart';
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

    return SingleChildScrollView(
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
                        child: _buildEstadoFiltro(theme),
                      ),
                      Expanded(
                        child: _buildEmpleadoFiltro(theme, empleados),
                      ),
                      if (estadoFiltro != 'todas' || empleadoFiltro.isNotEmpty)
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
                      _buildEstadoFiltro(theme),
                      _buildEmpleadoFiltro(theme, empleados),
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
    );
  }

  Widget _buildEmpleadoFiltro(AppTheme theme, List<Empleado> empleados) {
    final empleadoSeleccionado = empleadoFiltro.isNotEmpty
        ? empleados.firstWhere(
            (e) => e.id == empleadoFiltro,
            orElse: () => empleados.first,
          )
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Empleado',
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: theme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => _showEmpleadoSelectorDialog(context, theme, empleados),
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
                if (empleadoSeleccionado != null)
                  if (empleadoSeleccionado.foto != null)
                    CircleAvatar(
                      radius: 14,
                      backgroundImage: AssetImage(
                        'assets/images/avatares/${empleadoSeleccionado.foto}',
                      ),
                    )
                  else
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: theme.primary.withOpacity(0.1),
                      child: Icon(Icons.person, size: 16, color: theme.primary),
                    )
                else
                  Icon(Icons.people, color: theme.textSecondary, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    empleadoSeleccionado != null
                        ? '${empleadoSeleccionado.nombre} ${empleadoSeleccionado.apellido}'
                        : 'Todos los Empleados',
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

  void _showEmpleadoSelectorDialog(
    BuildContext context,
    AppTheme theme,
    List<Empleado> empleados,
  ) {
    final isMobile = MediaQuery.of(context).size.width <= 768;
    String searchQuery = '';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          final empleadosFiltrados = searchQuery.isEmpty
              ? empleados
              : empleados
                  .where((e) =>
                      '${e.nombre} ${e.apellido}'
                          .toLowerCase()
                          .contains(searchQuery.toLowerCase()) ||
                      e.puesto
                          .toLowerCase()
                          .contains(searchQuery.toLowerCase()) ||
                      e.area.toLowerCase().contains(searchQuery.toLowerCase()))
                  .toList();

          return Dialog(
            backgroundColor: theme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Container(
              width: isMobile ? double.infinity : 500,
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.7,
              ),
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
                        Icon(Icons.people, color: theme.primary, size: 24),
                        const SizedBox(width: 12),
                        Text(
                          'Filtrar por Empleado',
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
                  // Buscador
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: TextField(
                      onChanged: (value) {
                        setDialogState(() => searchQuery = value);
                      },
                      decoration: InputDecoration(
                        hintText: 'Buscar por nombre, puesto o área...',
                        hintStyle: GoogleFonts.inter(
                          fontSize: 14,
                          color: theme.textDisabled,
                        ),
                        prefixIcon: Icon(Icons.search, color: theme.primary),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: theme.border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: theme.border),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              BorderSide(color: theme.primary, width: 2),
                        ),
                        filled: true,
                        fillColor: theme.background,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                  // Lista de empleados
                  Flexible(
                    child: empleadosFiltrados.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.search_off,
                                    size: 48,
                                    color: theme.textDisabled,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'No se encontraron empleados',
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      color: theme.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : ListView(
                            shrinkWrap: true,
                            children: [
                              // Opción "Todos"
                              ListTile(
                                selected: empleadoFiltro.isEmpty,
                                selectedTileColor:
                                    theme.primary.withOpacity(0.1),
                                onTap: () {
                                  setState(() {
                                    empleadoFiltro = '';
                                  });
                                  Navigator.of(context).pop();
                                },
                                leading: CircleAvatar(
                                  radius: 20,
                                  backgroundColor:
                                      theme.primary.withOpacity(0.1),
                                  child: Icon(
                                    Icons.people,
                                    size: 20,
                                    color: theme.primary,
                                  ),
                                ),
                                title: Text(
                                  'Todos los Empleados',
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: empleadoFiltro.isEmpty
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                    color: theme.textPrimary,
                                  ),
                                ),
                                trailing: empleadoFiltro.isEmpty
                                    ? Icon(
                                        Icons.check_circle,
                                        color: theme.primary,
                                        size: 20,
                                      )
                                    : null,
                              ),
                              Divider(height: 1, color: theme.border),
                              ...empleadosFiltrados.map((empleado) {
                                final isSelected =
                                    empleado.id == empleadoFiltro;

                                return ListTile(
                                  selected: isSelected,
                                  selectedTileColor:
                                      theme.primary.withOpacity(0.1),
                                  onTap: () {
                                    setState(() {
                                      empleadoFiltro = empleado.id;
                                    });
                                    Navigator.of(context).pop();
                                  },
                                  leading: empleado.foto != null
                                      ? CircleAvatar(
                                          radius: 20,
                                          backgroundImage: AssetImage(
                                            'assets/images/avatares/${empleado.foto}',
                                          ),
                                        )
                                      : CircleAvatar(
                                          radius: 20,
                                          backgroundColor:
                                              theme.primary.withOpacity(0.1),
                                          child: Icon(
                                            Icons.person,
                                            size: 20,
                                            color: theme.primary,
                                          ),
                                        ),
                                  title: Text(
                                    '${empleado.nombre} ${empleado.apellido}',
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w500,
                                      color: theme.textPrimary,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${empleado.puesto} • ${empleado.area}',
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      color: theme.textSecondary,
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
                              }),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEstadoFiltro(AppTheme theme) {
    Color getEstadoColor(String estado) {
      switch (estado) {
        case 'completada':
          return theme.success;
        case 'pendiente':
          return theme.warning;
        case 'programada':
          return theme.primary;
        default:
          return theme.neutral;
      }
    }

    IconData getEstadoIcon(String estado) {
      switch (estado) {
        case 'completada':
          return Icons.check_circle;
        case 'pendiente':
          return Icons.schedule;
        case 'programada':
          return Icons.calendar_today;
        default:
          return Icons.filter_list;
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
          onTap: () => _showEstadoSelectorDialog(context, theme),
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
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(icon, size: 18, color: color),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    estadoFiltro == 'todas'
                        ? 'Todos los Estados'
                        : estadoFiltro[0].toUpperCase() +
                            estadoFiltro.substring(1),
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

  void _showEstadoSelectorDialog(BuildContext context, AppTheme theme) {
    final estadosOpciones = [
      {
        'value': 'todas',
        'label': 'Todos los Estados',
        'icon': Icons.filter_list
      },
      {
        'value': 'completada',
        'label': 'Completada',
        'icon': Icons.check_circle
      },
      {'value': 'pendiente', 'label': 'Pendiente', 'icon': Icons.schedule},
      {
        'value': 'programada',
        'label': 'Programada',
        'icon': Icons.calendar_today
      },
    ];

    Color getEstadoColor(String estado) {
      switch (estado) {
        case 'completada':
          return theme.success;
        case 'pendiente':
          return theme.warning;
        case 'programada':
          return theme.primary;
        default:
          return theme.neutral;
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
          width: 400,
          constraints: const BoxConstraints(maxHeight: 400),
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
                    final color = getEstadoColor(opcion['value'] as String);

                    return ListTile(
                      selected: isSelected,
                      selectedTileColor: theme.primary.withOpacity(0.1),
                      onTap: () {
                        setState(() {
                          estadoFiltro = opcion['value'] as String;
                        });
                        Navigator.of(context).pop();
                      },
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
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
}
