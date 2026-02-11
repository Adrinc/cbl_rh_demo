import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../widgets/header/page_header.dart';
import '../../theme/theme.dart';
import '../../models/models.dart';
import '../../providers/empleado_provider.dart';
import 'widgets/attendance_calendar.dart';
import 'widgets/attendance_summary.dart';
import 'widgets/attendance_form.dart';

/// Página Asistencia y Horarios
/// Tracking de asistencia, calendario y registros
class AsistenciaPage extends StatefulWidget {
  const AsistenciaPage({super.key});

  @override
  State<AsistenciaPage> createState() => _AsistenciaPageState();
}

class _AsistenciaPageState extends State<AsistenciaPage> {
  String? empleadoSeleccionado;
  DateTime? fechaSeleccionada;
  DateTime? mesSeleccionado;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width <= 768;
    final empleadoProvider = context.watch<EmpleadoProvider>();
    final empleados = empleadoProvider.empleados;

    // Seleccionar primer empleado por defecto
    if (empleadoSeleccionado == null && empleados.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() {
          empleadoSeleccionado = empleados.first.id;
        });
      });
    }

    final empleadoActual = empleados.isNotEmpty
        ? empleados.firstWhere(
            (e) => e.id == empleadoSeleccionado,
            orElse: () => empleados.first,
          )
        : null;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            titulo: 'Asistencia y Horarios',
            subtitulo: 'Gestión de registro de asistencia',
            breadcrumbs: const ['Inicio', 'Asistencia'],
            accionExtra: ElevatedButton.icon(
              onPressed: empleadoActual != null
                  ? () {
                      showDialog(
                        context: context,
                        builder: (context) => AttendanceForm(
                          empleadoId: empleadoActual.id,
                          fechaSeleccionada: fechaSeleccionada,
                          onSuccess: () => setState(() {}),
                        ),
                      );
                    }
                  : null,
              icon: const Icon(Icons.add_circle),
              label: const Text('Registrar Asistencia'),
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
          // Selectores
          Padding(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildEmpleadoSelector(theme, empleados),
                      const SizedBox(height: 16),
                      _buildMonthSelector(theme),
                    ],
                  )
                : Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: _buildEmpleadoSelector(theme, empleados),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 1,
                        child: _buildMonthSelector(theme),
                      ),
                    ],
                  ),
          ),
          // Contenido principal
          if (empleadoActual != null)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24),
              child: isMobile
                  ? Column(
                      children: [
                        // Mobile: Apilado verticalmente
                        AttendanceSummary(
                          empleadoId: empleadoActual.id,
                          mesSeleccionado: mesSeleccionado,
                        ),
                        const SizedBox(height: 16),
                        AttendanceCalendar(
                          empleadoId: empleadoActual.id,
                          fechaSeleccionada: fechaSeleccionada,
                          onDateSelected: (fecha) {
                            setState(() => fechaSeleccionada = fecha);
                          },
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Desktop: Calendario más grande a la izquierda
                        Expanded(
                          flex: 2,
                          child: AttendanceCalendar(
                            empleadoId: empleadoActual.id,
                            fechaSeleccionada: fechaSeleccionada,
                            onDateSelected: (fecha) {
                              setState(() => fechaSeleccionada = fecha);
                            },
                          ),
                        ),
                        const SizedBox(width: 20),
                        // Resumen más compacto a la derecha
                        Expanded(
                          flex: 1,
                          child: AttendanceSummary(
                            empleadoId: empleadoActual.id,
                            mesSeleccionado: mesSeleccionado,
                          ),
                        ),
                      ],
                    ),
            ),
          SizedBox(height: isMobile ? 24 : 40),
        ],
      ),
    );
  }

  Widget _buildEmpleadoSelector(AppTheme theme, List<Empleado> empleados) {
    final empleadoActual = empleados.isNotEmpty
        ? empleados.firstWhere(
            (e) => e.id == empleadoSeleccionado,
            orElse: () => empleados.first,
          )
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.person, color: theme.primary, size: 18),
            const SizedBox(width: 8),
            Text(
              'Empleado',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: theme.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => _showEmpleadoSelector(context, theme, empleados),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              border: Border.all(color: theme.border),
              borderRadius: BorderRadius.circular(8),
              color: theme.surface,
            ),
            child: Row(
              children: [
                if (empleadoActual?.foto != null)
                  CircleAvatar(
                    radius: 16,
                    backgroundImage: AssetImage(
                      'assets/images/avatares/${empleadoActual!.foto}',
                    ),
                  )
                else
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: theme.primary.withOpacity(0.1),
                    child: Icon(Icons.person, size: 18, color: theme.primary),
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    empleadoActual != null
                        ? '${empleadoActual.nombre} ${empleadoActual.apellido}'
                        : 'Seleccionar empleado',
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

  void _showEmpleadoSelector(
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
                          'Seleccionar Empleado',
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
                        : ListView.separated(
                            shrinkWrap: true,
                            itemCount: empleadosFiltrados.length,
                            separatorBuilder: (context, index) => Divider(
                              height: 1,
                              color: theme.border,
                            ),
                            itemBuilder: (context, index) {
                              final empleado = empleadosFiltrados[index];
                              final isSelected =
                                  empleado.id == empleadoSeleccionado;

                              return ListTile(
                                selected: isSelected,
                                selectedTileColor:
                                    theme.primary.withOpacity(0.1),
                                onTap: () {
                                  setState(() {
                                    empleadoSeleccionado = empleado.id;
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
                            },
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

  Widget _buildMonthSelector(AppTheme theme) {
    final now = DateTime.now();
    final mes = mesSeleccionado ?? now;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.calendar_month, color: theme.accent, size: 18),
            const SizedBox(width: 8),
            Text(
              'Mes de Resumen',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: theme.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: theme.border),
            borderRadius: BorderRadius.circular(8),
            color: theme.surface,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${_getNombreMes(mes.month)} ${mes.year}',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: theme.textPrimary,
                  ),
                ),
              ),
              // Botón mes anterior
              IconButton(
                icon: Icon(Icons.chevron_left, color: theme.primary, size: 20),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: () {
                  final anterior = DateTime(mes.year, mes.month - 1, 1);
                  setState(() => mesSeleccionado = anterior);
                },
              ),
              const SizedBox(width: 4),
              // Botón mes siguiente
              IconButton(
                icon: Icon(Icons.chevron_right, color: theme.primary, size: 20),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: () {
                  final siguiente = DateTime(mes.year, mes.month + 1, 1);
                  setState(() => mesSeleccionado = siguiente);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _getNombreMes(int mes) {
    const meses = [
      'Enero',
      'Febrero',
      'Marzo',
      'Abril',
      'Mayo',
      'Junio',
      'Julio',
      'Agosto',
      'Septiembre',
      'Octubre',
      'Noviembre',
      'Diciembre',
    ];
    return meses[mes - 1];
  }
}
