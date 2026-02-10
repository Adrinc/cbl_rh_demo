import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/models.dart';
import '../../../theme/theme.dart';
import 'vacante_form.dart';
import 'candidato_list.dart';

/// Tarjeta visual para mostrar una vacante
class VacanteCard extends StatelessWidget {
  final Vacante vacante;
  final VoidCallback? onRefresh;

  const VacanteCard({
    super.key,
    required this.vacante,
    this.onRefresh,
  });

  Color _getEstadoColor(String estado, AppTheme theme) {
    switch (estado.toLowerCase()) {
      case 'abierta':
        return theme.success;
      case 'en_proceso':
        return theme.primary;
      case 'cerrada':
        return theme.error;
      case 'cancelada':
        return theme.neutral;
      default:
        return theme.border;
    }
  }

  IconData _getEstadoIcon(String estado) {
    switch (estado.toLowerCase()) {
      case 'abierta':
        return Icons.check_circle;
      case 'en_proceso':
        return Icons.hourglass_bottom;
      case 'cerrada':
        return Icons.lock;
      case 'cancelada':
        return Icons.cancel;
      default:
        return Icons.help_outline;
    }
  }

  String _formatearFecha(DateTime fecha) {
    final meses = [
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
    return '${fecha.day} de ${meses[fecha.month - 1]}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final estadoColor = _getEstadoColor(vacante.estado, theme);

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
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            color: estadoColor.withOpacity(0.1),
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Esquina del estado
                Container(
                  decoration: BoxDecoration(
                    color: estadoColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.all(10),
                  child: Icon(
                    _getEstadoIcon(vacante.estado),
                    size: 20,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 16),
                // Información
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        vacante.titulo,
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.business,
                              size: 14, color: theme.textSecondary),
                          const SizedBox(width: 6),
                          Text(
                            vacante.area,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: theme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Badge estado
                Container(
                  decoration: BoxDecoration(
                    color: estadoColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: Text(
                    vacante.estado[0].toUpperCase() +
                        vacante.estado.substring(1),
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Contenido
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Descripción
                if (vacante.descripcion.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Descripción',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: theme.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        vacante.descripcion,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                // Requisitos
                if (vacante.requisitos.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Requisitos',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: theme.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: vacante.requisitos.take(3).map((req) {
                          return Container(
                            decoration: BoxDecoration(
                              color: theme.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: theme.primary.withOpacity(0.3),
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            child: Text(
                              req,
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: theme.primary,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      if (vacante.requisitos.length > 3)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            '+${vacante.requisitos.length - 3} más',
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              color: theme.textSecondary,
                            ),
                          ),
                        ),
                      const SizedBox(height: 12),
                    ],
                  ),
                // Stats
                Container(
                  decoration: BoxDecoration(
                    color: theme.background,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: theme.border),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStat(
                        theme,
                        Icons.person_add,
                        '${vacante.candidatosTotal}',
                        'Candidatos',
                      ),
                      Container(width: 1, color: theme.border),
                      _buildStat(
                        theme,
                        Icons.calendar_today,
                        _formatearFecha(vacante.fechaApertura),
                        'Abierta',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Footer con acciones
          Container(
            decoration: BoxDecoration(
              color: theme.background,
              border: Border(top: BorderSide(color: theme.border)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Botón Ver Candidatos
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => Dialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Container(
                            constraints: const BoxConstraints(maxWidth: 700),
                            decoration: BoxDecoration(
                              color: theme.surface,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                Container(
                                  color: theme.primary,
                                  padding: const EdgeInsets.all(20),
                                  child: Row(
                                    children: [
                                      Icon(Icons.people,
                                          color: Colors.white, size: 28),
                                      const SizedBox(width: 12),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Candidatos - ${vacante.titulo}',
                                            style: GoogleFonts.inter(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      IconButton(
                                        icon: const Icon(Icons.close,
                                            color: Colors.white),
                                        onPressed: () => Navigator.pop(context),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: CandidatoList(
                                    vacanteId: vacante.id,
                                    onRefresh: () => onRefresh?.call(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.people),
                    label: Text(
                      'Ver Candidatos (${vacante.candidatosTotal})',
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.primary,
                      side: BorderSide(color: theme.primary),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Botón Editar
                IconButton(
                  icon: Icon(Icons.edit, color: theme.primary, size: 18),
                  tooltip: 'Editar',
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => VacanteForm(
                        vacante: vacante,
                        onSuccess: () => onRefresh?.call(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(
    AppTheme theme,
    IconData icon,
    String value,
    String label,
  ) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: theme.primary),
          const SizedBox(height: 6),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: theme.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 11,
              color: theme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
