import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/theme.dart';

/// Widget de alertas mostrando cumpleaños, aniversarios y eventos próximos
class AlertsWidget extends StatelessWidget {
  const AlertsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width <= 768;

    // Datos simulados de alertas
    final alerts = [
      {
        'tipo': 'cumpleaños',
        'titulo': 'Cumpleaños de Carlos Méndez',
        'fecha': '12 de febrero',
        'icono': Icons.cake,
        'color': theme.accent,
        'bg': theme.accent.withOpacity(0.1),
      },
      {
        'tipo': 'aniversario',
        'titulo': 'Aniversario: María López (5 años)',
        'fecha': '15 de febrero',
        'icono': Icons.celebration,
        'color': theme.secondary,
        'bg': theme.secondary.withOpacity(0.1),
      },
      {
        'tipo': 'certificacion',
        'titulo': 'Certificación vence: ISO 9001',
        'fecha': 'En 7 días',
        'icono': Icons.card_membership,
        'color': theme.warning,
        'bg': theme.warning.withOpacity(0.1),
      },
      {
        'tipo': 'evaluacion',
        'titulo': 'Evaluación vencida: Juan Rodríguez',
        'fecha': '5 días desde la vencida',
        'icono': Icons.warning,
        'color': theme.error,
        'bg': theme.error.withOpacity(0.1),
      },
    ];

    return Container(
      padding: EdgeInsets.all(isMobile ? 12 : 20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título
          Row(
            children: [
              Icon(
                Icons.notifications_active,
                color: theme.primary,
                size: 20,
              ),
              const SizedBox(width: 10),
              Text(
                'Alertas y Eventos',
                style: GoogleFonts.inter(
                  fontSize: isMobile ? 14 : 16,
                  fontWeight: FontWeight.w600,
                  color: theme.textPrimary,
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: theme.error.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${alerts.length}',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: theme.error,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Alertas lista
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: alerts.length,
            separatorBuilder: (context, index) => Divider(
              color: theme.border,
              height: 16,
            ),
            itemBuilder: (context, index) {
              final alert = alerts[index];
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: alert['bg'] as Color,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: (alert['color'] as Color).withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: (alert['color'] as Color).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        alert['icono'] as IconData,
                        color: alert['color'] as Color,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            alert['titulo'] as String,
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: theme.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            alert['fecha'] as String,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: theme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
