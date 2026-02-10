import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../models/models.dart';
import '../../../providers/asistencia_provider.dart';
import '../../../theme/theme.dart';

/// Calendario visual de asistencia codificado por colores
class AttendanceCalendar extends StatefulWidget {
  final String empleadoId;
  final DateTime? fechaSeleccionada;
  final ValueChanged<DateTime>? onDateSelected;

  const AttendanceCalendar({
    super.key,
    required this.empleadoId,
    this.fechaSeleccionada,
    this.onDateSelected,
  });

  @override
  State<AttendanceCalendar> createState() => _AttendanceCalendarState();
}

class _AttendanceCalendarState extends State<AttendanceCalendar> {
  late DateTime focusedDay;
  late DateTime selectedDay;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    focusedDay = now;
    selectedDay = widget.fechaSeleccionada ?? now;
  }

  Color _getAttendanceColor(Asistencia? asistencia, AppTheme theme) {
    if (asistencia == null) return theme.border;

    switch (asistencia.tipo.toLowerCase()) {
      case 'presente':
        return theme.success; // Verde
      case 'tarde':
        return theme.warning; // Amarillo
      case 'falta':
        return theme.error; // Rojo
      case 'justificada':
        return theme.primary; // Azul
      case 'vacaciones':
      case 'incapacidad':
        return theme.accent; // Púrpura
      default:
        return theme.neutral; // Gris
    }
  }

  String _getAttendanceLabel(Asistencia? asistencia) {
    if (asistencia == null) return '';
    return asistencia.tipo[0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final asistenciaProvider = context.watch<AsistenciaProvider>();

    return Container(
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: theme.textPrimary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Calendario de Asistencia',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: theme.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          TableCalendar<Asistencia>(
            firstDay: DateTime(2026, 1, 1),
            lastDay: DateTime(2026, 12, 31),
            focusedDay: focusedDay,
            selectedDayPredicate: (day) => isSameDay(selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                this.selectedDay = selectedDay;
                this.focusedDay = focusedDay;
              });
              widget.onDateSelected?.call(selectedDay);
            },
            eventLoader: (day) {
              final asistencia = asistenciaProvider.obtenerAsistenciaPorFecha(
                widget.empleadoId,
                day,
              );
              return asistencia != null ? [asistencia] : [];
            },
            calendarStyle: CalendarStyle(
              // Días especiales
              selectedDecoration: BoxDecoration(
                color: theme.primary,
                shape: BoxShape.circle,
              ),
              todayDecoration: BoxDecoration(
                color: theme.primary.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              // Días normales
              defaultDecoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(4),
              ),
              weekendDecoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(4),
              ),
              // Fuentes
              defaultTextStyle: GoogleFonts.inter(fontSize: 14),
              weekendTextStyle: GoogleFonts.inter(fontSize: 14),
              selectedTextStyle: GoogleFonts.inter(
                fontSize: 14,
                color: Colors.white,
              ),
              // Marcadores de eventos
              markerDecoration: BoxDecoration(
                shape: BoxShape.circle,
              ),
              // Botones de navegación
              outsideTextStyle: GoogleFonts.inter(
                fontSize: 14,
                color: theme.textDisabled,
              ),
            ),
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: theme.textPrimary,
              ),
              leftChevronIcon: Icon(
                Icons.chevron_left,
                color: theme.primary,
              ),
              rightChevronIcon: Icon(
                Icons.chevron_right,
                color: theme.primary,
              ),
            ),
            daysOfWeekStyle: DaysOfWeekStyle(
              weekdayStyle: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: theme.textSecondary,
              ),
              weekendStyle: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: theme.error,
              ),
            ),
            // Renderizador de eventos
            eventLoader: (day) {
              final asistencia = asistenciaProvider.obtenerAsistenciaPorFecha(
                widget.empleadoId,
                day,
              );
              return asistencia != null ? [asistencia] : [];
            },
            calendarBuilders: CalendarBuilders(
              markerBuilder: (context, day, events) {
                if (events.isEmpty) return const SizedBox();

                final asistencia = events.first as Asistencia;
                final color = _getAttendanceColor(asistencia, theme);

                return Positioned(
                  bottom: 1,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        _getAttendanceLabel(asistencia),
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          // Leyenda de colores
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _buildLegendItem(theme, theme.success, 'Presente'),
              _buildLegendItem(theme, theme.warning, 'Tarde'),
              _buildLegendItem(theme, theme.error, 'Falta'),
              _buildLegendItem(theme, theme.primary, 'Justificada'),
              _buildLegendItem(theme, theme.accent, 'Vacaciones'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(AppTheme theme, Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: theme.textSecondary,
          ),
        ),
      ],
    );
  }
}
