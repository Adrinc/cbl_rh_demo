import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../helpers/constants.dart';
import '../../theme/theme.dart';
import '../../widgets/header/page_header.dart';
import 'widgets/payroll_summary.dart';
import 'widgets/period_selector.dart';

/// Página de gestión de Nómina y Pagos
class NominaPage extends StatefulWidget {
  const NominaPage({super.key});

  @override
  State<NominaPage> createState() => _NominaPageState();
}

class _NominaPageState extends State<NominaPage> {
  late DateTime periodoSeleccionado;

  @override
  void initState() {
    super.initState();
    // Inicializar con el período actual
    final ahora = DateTime.now();
    periodoSeleccionado = DateTime(ahora.year, ahora.month);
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
            titulo: 'Nómina y Pagos',
            subtitulo: 'Gestión de nómina y procesamiento de pagos',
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
                // Sección de instrucciones
                Container(
                  decoration: BoxDecoration(
                    color: theme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: theme.primary.withOpacity(0.3),
                    ),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: theme.primary,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Gestión de Nómina Confidencial',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: theme.primary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Este módulo contiene información sensible sobre salarios. Solo se muestran resúmenes generales por privacidad y conformidad regulatoria.',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: theme.textSecondary,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                // Selector de período
                Text(
                  'Seleccionar Período',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: theme.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                PeriodSelector(
                  periodoActual: periodoSeleccionado,
                  onPeriodoChanged: (DateTime nuevoPeriodo) {
                    setState(() {
                      periodoSeleccionado = nuevoPeriodo;
                    });
                  },
                ),
                const SizedBox(height: 28),
                // Resumen de nómina
                Text(
                  'Resumen del Período',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: theme.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                PayrollSummary(
                  periodiNomina: periodoSeleccionado,
                ),
                const SizedBox(height: 28),
                // Información adicional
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
                      Row(
                        children: [
                          Icon(
                            Icons.security,
                            size: 20,
                            color: theme.warning,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Políticas de Nómina',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: theme.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildPolicyItem(
                        theme,
                        Icons.calendar_month,
                        'Período de Pago',
                        'Mensual - Primer día útil del mes siguiente',
                      ),
                      const SizedBox(height: 12),
                      _buildPolicyItem(
                        theme,
                        Icons.attach_money,
                        'Conceptos Incluidos',
                        'Salario base, bonificaciones, descuentos, retenciones fiscales',
                      ),
                      const SizedBox(height: 12),
                      _buildPolicyItem(
                        theme,
                        Icons.verified_user,
                        'Confidencialidad',
                        'Detalles individuales solo visibles para administradores',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                // Botones de acción
                if (!isMobile)
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            _mostrarMensajeSimulado(
                              context,
                              'Descargando PDF...',
                              theme,
                            );
                          },
                          icon: const Icon(Icons.download),
                          label: const Text('Exportar PDF'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                            ),
                            side: BorderSide(color: theme.border),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            _mostrarMensajeSimulado(
                              context,
                              'Descargando Excel...',
                              theme,
                            );
                          },
                          icon: const Icon(Icons.table_chart),
                          label: const Text('Exportar Excel'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                            ),
                            side: BorderSide(color: theme.border),
                          ),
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
                            _mostrarMensajeSimulado(
                              context,
                              'Descargando PDF...',
                              theme,
                            );
                          },
                          icon: const Icon(Icons.download),
                          label: const Text('Exportar PDF'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                            ),
                            side: BorderSide(color: theme.border),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            _mostrarMensajeSimulado(
                              context,
                              'Descargando Excel...',
                              theme,
                            );
                          },
                          icon: const Icon(Icons.table_chart),
                          label: const Text('Exportar Excel'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                            ),
                            side: BorderSide(color: theme.border),
                          ),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPolicyItem(
    AppTheme theme,
    IconData icon,
    String titulo,
    String descripcion,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 18,
          color: theme.primary,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: theme.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                descripcion,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: theme.textSecondary,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _mostrarMensajeSimulado(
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
