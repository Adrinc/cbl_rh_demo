import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../models/models.dart';
import '../../../providers/nomina_provider.dart';
import '../../../theme/theme.dart';

/// Panel de resumen de nómina para un período específico
class PayrollSummary extends StatelessWidget {
  final DateTime periodiNomina;

  const PayrollSummary({
    super.key,
    required this.periodiNomina,
  });

  String _obtenerNombreMes(int mes) {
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

  Color _getStatusColor(String estado, AppTheme theme) {
    switch (estado.toLowerCase()) {
      case 'pagada':
        return theme.success;
      case 'calculada':
        return theme.primary;
      case 'pendiente':
        return theme.warning;
      default:
        return theme.neutral;
    }
  }

  IconData _getStatusIcon(String estado) {
    switch (estado.toLowerCase()) {
      case 'pagada':
        return Icons.check_circle;
      case 'calculada':
        return Icons.pending_actions;
      case 'pendiente':
        return Icons.schedule;
      default:
        return Icons.help_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final nominaProvider = context.watch<NominaProvider>();

    // Obtener la nómina del período
    final nomina = nominaProvider.obtenerNominaPorPeriodo(periodiNomina);

    if (nomina == null) {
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
        child: Center(
          child: Column(
            children: [
              Icon(
                Icons.no_accounts,
                size: 48,
                color: theme.textDisabled,
              ),
              const SizedBox(height: 12),
              Text(
                'No hay nómina registrada para este período',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: theme.textSecondary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final statusColor = _getStatusColor(nomina.estado, theme);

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
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Resumen de Nómina',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: theme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${_obtenerNombreMes(periodiNomina.month)} ${periodiNomina.year}',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: theme.textSecondary,
                    ),
                  ),
                ],
              ),
              // Status badge
              Container(
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _getStatusIcon(nomina.estado),
                      size: 14,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      nomina.estado[0].toUpperCase() +
                          nomina.estado.substring(1),
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Información principal
          Container(
            decoration: BoxDecoration(
              color: theme.background,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: theme.border),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildInfoRow(
                  theme,
                  Icons.people,
                  'Empleados Procesados',
                  '${nomina.empleadosTotal}',
                ),
                const SizedBox(height: 12),
                Container(
                  height: 1,
                  color: theme.border,
                ),
                const SizedBox(height: 12),
                _buildInfoRow(
                  theme,
                  Icons.calendar_today,
                  'Período',
                  '${_obtenerNombreMes(periodiNomina.month)} 2026',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Fecha de pago (si está pagada)
          if (nomina.estado == 'pagada' && nomina.fechaPago != null)
            Container(
              decoration: BoxDecoration(
                color: theme.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: theme.success.withOpacity(0.3),
                ),
              ),
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    size: 18,
                    color: theme.success,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pagado',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: theme.success,
                          ),
                        ),
                        Text(
                          'Fecha de pago: ${nomina.fechaPago!.day}/${nomina.fechaPago!.month}/${nomina.fechaPago!.year}',
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: theme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          else if (nomina.estado == 'calculada')
            Container(
              decoration: BoxDecoration(
                color: theme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: theme.primary.withOpacity(0.3),
                ),
              ),
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(
                    Icons.pending_actions,
                    size: 18,
                    color: theme.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nómina Calculada',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: theme.primary,
                          ),
                        ),
                        Text(
                          'Pendiente de revisión y aprobación',
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: theme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 16),
          // Aviso de privacidad
          Container(
            decoration: BoxDecoration(
              color: theme.warning.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: theme.warning.withOpacity(0.3),
              ),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(
                  Icons.lock,
                  size: 16,
                  color: theme.warning,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Información sensible: Solo administradores pueden ver detalles de salarios individuales',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: theme.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Botón de acción
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content:
                        const Text('Acceso a detalles de nómina restringido'),
                    backgroundColor: theme.warning,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              icon: const Icon(Icons.lock),
              label: const Text('Acceso Restringido - Ver Detalles'),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.border,
                foregroundColor: theme.textSecondary,
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    AppTheme theme,
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: theme.primary),
            const SizedBox(width: 10),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: theme.textSecondary,
              ),
            ),
          ],
        ),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: theme.textPrimary,
          ),
        ),
      ],
    );
  }
}
