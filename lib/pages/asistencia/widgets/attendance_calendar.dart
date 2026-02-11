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
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.calendar_month, color: theme.primary, size: 22),
              const SizedBox(width: 10),
              Text(
                'Calendario de Asistencia',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: theme.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          TableCalendar<Asistencia>(
            firstDay: DateTime(2026, 1, 1),
            lastDay: DateTime(2026, 12, 31),
            focusedDay: focusedDay,
            selectedDayPredicate: (day) => isSameDay(selectedDay, day),
            rowHeight:
                125, // Altura de cada fila de días (más grande para desktop)
            daysOfWeekHeight: 35, // Altura del header de días de la semana
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                this.selectedDay = selectedDay;
                this.focusedDay = focusedDay;
              });
              widget.onDateSelected?.call(selectedDay);
            },
            eventLoader: (day) {
              final asistencia =
                  asistenciaProvider.getAsistenciaByEmpleadoAndFecha(
                widget.empleadoId,
                day,
              );
              return asistencia != null ? [asistencia] : [];
            },
            calendarStyle: CalendarStyle(
              // Días especiales
              selectedDecoration: BoxDecoration(
                color: theme.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              todayDecoration: BoxDecoration(
                color: theme.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: theme.primary, width: 2),
              ),
              // Días normales
              defaultDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
              ),
              weekendDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
              ),
              outsideDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
              ),
              // Fuentes
              defaultTextStyle: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
              weekendTextStyle: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: theme.error,
              ),
              selectedTextStyle: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
              todayTextStyle: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: theme.primary,
              ),
              outsideTextStyle: GoogleFonts.inter(
                fontSize: 15,
                color: theme.textDisabled,
              ),
              // Sin markers - usaremos cellBuilder
              markersMaxCount: 0,
              canMarkersOverflow: false,
            ),
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: GoogleFonts.inter(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: theme.textPrimary,
              ),
              leftChevronIcon: Icon(
                Icons.chevron_left,
                color: theme.primary,
                size: 24,
              ),
              rightChevronIcon: Icon(
                Icons.chevron_right,
                color: theme.primary,
                size: 24,
              ),
              decoration: BoxDecoration(
                color: theme.background,
                borderRadius: BorderRadius.circular(8),
              ),
              headerPadding: const EdgeInsets.symmetric(vertical: 8),
            ),
            daysOfWeekStyle: DaysOfWeekStyle(
              weekdayStyle: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: theme.textSecondary,
              ),
              weekendStyle: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: theme.error,
              ),
            ),
            calendarBuilders: CalendarBuilders(
              // Construir cada celda del día con color de fondo
              defaultBuilder: (context, day, focusedDay) {
                final asistencia =
                    asistenciaProvider.getAsistenciaByEmpleadoAndFecha(
                  widget.empleadoId,
                  day,
                );
                return _buildDayCell(day, asistencia, theme, false, false);
              },
              selectedBuilder: (context, day, focusedDay) {
                final asistencia =
                    asistenciaProvider.getAsistenciaByEmpleadoAndFecha(
                  widget.empleadoId,
                  day,
                );
                return _buildDayCell(day, asistencia, theme, true, false);
              },
              todayBuilder: (context, day, focusedDay) {
                final asistencia =
                    asistenciaProvider.getAsistenciaByEmpleadoAndFecha(
                  widget.empleadoId,
                  day,
                );
                return _buildDayCell(day, asistencia, theme, false, true);
              },
            ),
          ),
          const SizedBox(height: 20),
          // Leyenda de colores - más compacta
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.background,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: theme.border),
            ),
            child: Wrap(
              spacing: 16,
              runSpacing: 10,
              children: [
                _buildLegendItem(theme, theme.success, 'Presente'),
                _buildLegendItem(theme, theme.warning, 'Tarde'),
                _buildLegendItem(theme, theme.error, 'Falta'),
                _buildLegendItem(theme, theme.primary, 'Justificada'),
                _buildLegendItem(theme, theme.accent, 'Vacaciones'),
              ],
            ),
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
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color.withOpacity(0.3),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: color, width: 1.5),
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

  // Construir celda personalizada para cada día
  Widget _buildDayCell(
    DateTime day,
    Asistencia? asistencia,
    AppTheme theme,
    bool isSelected,
    bool isToday,
  ) {
    final color = _getAttendanceColor(asistencia, theme);
    final hasAttendance = asistencia != null;

    return Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isSelected
            ? theme.primary
            : hasAttendance
                ? color.withOpacity(0.15)
                : null,
        borderRadius: BorderRadius.circular(8),
        border: isToday
            ? Border.all(color: theme.primary, width: 2)
            : hasAttendance
                ? Border.all(color: color.withOpacity(0.5), width: 1.5)
                : null,
      ),
      child: Center(
        child: Text(
          '${day.day}',
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight:
                hasAttendance || isToday ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? Colors.white
                : isToday
                    ? theme.primary
                    : hasAttendance
                        ? color
                        : theme.textPrimary,
          ),
        ),
      ),
    );
  }
}
