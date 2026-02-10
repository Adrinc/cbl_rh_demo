import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../widgets/header/page_header.dart';
import '../../theme/theme.dart';
import '../../providers/empleado_provider.dart';
import '../../providers/asistencia_provider.dart';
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

    final empleadoActual = empleados.firstWhere(
      (e) => e.id == empleadoSeleccionado,
      orElse: () => empleados.isNotEmpty ? empleados.first : null,
    );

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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Selector de empleado
                  Text(
                    'Empleado',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: theme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: empleadoSeleccionado,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: theme.border),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                    ),
                    items: empleados
                        .map((emp) => DropdownMenuItem(
                              value: emp.id,
                              child: Text('${emp.nombre} ${emp.apellido}'),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() => empleadoSeleccionado = value);
                    },
                  ),
                  const SizedBox(height: 16),
                  // Selector de mes
                  Text(
                    'Mes de Resumen',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: theme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildMonthSelector(theme),
                ],
              ),
            ),
            // Contenido principal
            if (empleadoActual != null)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24),
                child: isMobile
                    ? Column(
                        spacing: 20,
                        children: [
                          // Mobile: Apilado verticalmente
                          AttendanceSummary(
                            empleadoId: empleadoActual.id,
                            mesSeleccionado: mesSeleccionado,
                          ),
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
                        spacing: 20,
                        children: [
                          // Desktop: Lado a lado
                          Expanded(
                            flex: 1,
                            child: AttendanceSummary(
                              empleadoId: empleadoActual.id,
                              mesSeleccionado: mesSeleccionado,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: AttendanceCalendar(
                              empleadoId: empleadoActual.id,
                              fechaSeleccionada: fechaSeleccionada,
                              onDateSelected: (fecha) {
                                setState(() => fechaSeleccionada = fecha);
                              },
                            ),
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

  Widget _buildMonthSelector(AppTheme theme) {
    final now = DateTime.now();
    final mes = mesSeleccionado ?? now;

    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: theme.border),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                Icon(Icons.calendar_month, size: 18, color: theme.primary),
                const SizedBox(width: 10),
                Text(
                  '${_getNombreMes(mes.month)} ${mes.year}',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: theme.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        // Botón mes anterior
        IconButton(
          icon: Icon(Icons.chevron_left, color: theme.primary),
          onPressed: () {
            final anterior = (mesSeleccionado ?? DateTime.now())
                .subtract(const Duration(days: 32));
            setState(() => mesSeleccionado = anterior);
          },
        ),
        // Botón mes siguiente
        IconButton(
          icon: Icon(Icons.chevron_right, color: theme.primary),
          onPressed: () {
            final siguiente = (mesSeleccionado ?? DateTime.now())
                .add(const Duration(days: 32));
            setState(() => mesSeleccionado = siguiente);
          },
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
