import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../helpers/constants.dart';
import '../../theme/theme.dart';
import '../../widgets/header/page_header.dart';
import 'widgets/attendance_report_chart.dart';
import 'widgets/performance_report_chart.dart';
import 'widgets/turnover_chart.dart';

/// Página de Reportes y Analytics
class ReportesPage extends StatefulWidget {
  const ReportesPage({super.key});

  @override
  State<ReportesPage> createState() => _ReportesPageState();
}

class _ReportesPageState extends State<ReportesPage> {
  DateTime? fechaInicio;
  DateTime? fechaFin;

  @override
  void initState() {
    super.initState();
    // Inicializar con el mes actual
    final ahora = DateTime.now();
    fechaInicio = DateTime(ahora.year, ahora.month, 1);
    fechaFin = DateTime(ahora.year, ahora.month + 1, 0);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    return SingleChildScrollView(
      child: Column(
        children: [
          // Header
          const PageHeader(
            titulo: 'Reportes y Análisis',
            subtitulo: 'Estadísticas e insights de recursos humanos',
          ),
          // Contenido principal
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 24,
              vertical: isMobile ? 16 : 24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Sección de filtros
                Container(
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
                        'Filtros de Fecha',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (!isMobile)
                        Row(
                          children: [
                            Expanded(
                              child: _buildDatePickerButton(
                                context,
                                theme,
                                'Fecha Inicio',
                                fechaInicio,
                                (nueva) {
                                  setState(() {
                                    fechaInicio = nueva;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildDatePickerButton(
                                context,
                                theme,
                                'Fecha Fin',
                                fechaFin,
                                (nueva) {
                                  setState(() {
                                    fechaFin = nueva;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            OutlinedButton.icon(
                              onPressed: () {
                                final ahora = DateTime.now();
                                setState(() {
                                  fechaInicio =
                                      DateTime(ahora.year, ahora.month, 1);
                                  fechaFin =
                                      DateTime(ahora.year, ahora.month + 1, 0);
                                });
                              },
                              icon: const Icon(Icons.refresh),
                              label: const Text('Reiniciar'),
                            ),
                          ],
                        )
                      else
                        Column(
                          children: [
                            _buildDatePickerButton(
                              context,
                              theme,
                              'Fecha Inicio',
                              fechaInicio,
                              (nueva) {
                                setState(() {
                                  fechaInicio = nueva;
                                });
                              },
                            ),
                            const SizedBox(height: 12),
                            _buildDatePickerButton(
                              context,
                              theme,
                              'Fecha Fin',
                              fechaFin,
                              (nueva) {
                                setState(() {
                                  fechaFin = nueva;
                                });
                              },
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  final ahora = DateTime.now();
                                  setState(() {
                                    fechaInicio =
                                        DateTime(ahora.year, ahora.month, 1);
                                    fechaFin = DateTime(
                                        ahora.year, ahora.month + 1, 0);
                                  });
                                },
                                icon: const Icon(Icons.refresh),
                                label: const Text('Reiniciar'),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                // Gráfico de asistencia
                AttendanceReportChart(
                  fechaInicio: fechaInicio,
                  fechaFin: fechaFin,
                ),
                const SizedBox(height: 28),
                // Gráfico de desempeño
                PerformanceReportChart(
                  fechaInicio: fechaInicio,
                  fechaFin: fechaFin,
                ),
                const SizedBox(height: 28),
                // Gráfico de rotación
                TurnoverChart(
                  fechaInicio: fechaInicio,
                  fechaFin: fechaFin,
                ),
                const SizedBox(height: 28),
                // Panel de exportación
                Container(
                  decoration: BoxDecoration(
                    color: theme.background,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: theme.border),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Exportar Reportes',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (!isMobile)
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  _mostrarMensajeExportacion(
                                    context,
                                    'Exportando a PDF...',
                                    theme,
                                  );
                                },
                                icon: const Icon(Icons.file_download),
                                label: const Text('Descargar PDF'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  _mostrarMensajeExportacion(
                                    context,
                                    'Exportando a Excel...',
                                    theme,
                                  );
                                },
                                icon: const Icon(Icons.table_chart),
                                label: const Text('Descargar Excel'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  _mostrarMensajeExportacion(
                                    context,
                                    'Enviando por correo...',
                                    theme,
                                  );
                                },
                                icon: const Icon(Icons.email),
                                label: const Text('Enviar por Email'),
                              ),
                            ),
                          ],
                        )
                      else
                        Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  _mostrarMensajeExportacion(
                                    context,
                                    'Exportando a PDF...',
                                    theme,
                                  );
                                },
                                icon: const Icon(Icons.file_download),
                                label: const Text('Descargar PDF'),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  _mostrarMensajeExportacion(
                                    context,
                                    'Exportando a Excel...',
                                    theme,
                                  );
                                },
                                icon: const Icon(Icons.table_chart),
                                label: const Text('Descargar Excel'),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  _mostrarMensajeExportacion(
                                    context,
                                    'Enviando por correo...',
                                    theme,
                                  );
                                },
                                icon: const Icon(Icons.email),
                                label: const Text('Enviar por Email'),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDatePickerButton(
    BuildContext context,
    AppTheme theme,
    String label,
    DateTime? fecha,
    Function(DateTime) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: theme.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        OutlinedButton(
          onPressed: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: fecha ?? DateTime.now(),
              firstDate: DateTime(2020),
              lastDate: DateTime(2030),
            );
            if (picked != null) {
              onChanged(picked);
            }
          },
          child: Text(
            fecha != null
                ? '${fecha.day}/${fecha.month}/${fecha.year}'
                : 'Seleccionar',
            style: GoogleFonts.inter(
              fontSize: 13,
              color: theme.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  void _mostrarMensajeExportacion(
    BuildContext context,
    String mensaje,
    AppTheme theme,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: theme.success,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
