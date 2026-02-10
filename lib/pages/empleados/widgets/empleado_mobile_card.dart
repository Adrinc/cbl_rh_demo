import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../models/models.dart';
import '../../../providers/empleado_provider.dart';
import '../../../theme/theme.dart';
import '../../../widgets/status_badge.dart';
import '../../../widgets/avatar_widget.dart';
import 'empleado_form.dart';

/// Tarjeta de empleado para visualización en mobile
class EmpleadoMobileCard extends StatelessWidget {
  final Empleado empleado;
  final VoidCallback? onRefresh;

  const EmpleadoMobileCard({
    super.key,
    required this.empleado,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final empleadoProvider = context.read<EmpleadoProvider>();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: theme.textPrimary.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header con avatar y nombre
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                AvatarWidget(
                  fotoPath: empleado.foto,
                  nombre: '${empleado.nombre} ${empleado.apellido}',
                  radius: 28,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${empleado.nombre} ${empleado.apellido}',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        empleado.puesto,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: theme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                StatusBadge.empleado(estado: empleado.estado),
              ],
            ),
          ),
          Divider(color: theme.border, height: 1),
          // Información
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildInfoRow(
                  theme,
                  'Área',
                  empleado.area,
                  Icons.business,
                ),
                const SizedBox(height: 12),
                _buildInfoRow(
                  theme,
                  'Antigüedad',
                  '${DateTime.now().difference(empleado.fechaIngreso).inDays ~/ 365} años',
                  Icons.calendar_today,
                ),
                if (empleado.email != null) ...[
                  const SizedBox(height: 12),
                  _buildInfoRow(
                    theme,
                    'Email',
                    empleado.email!,
                    Icons.email,
                  ),
                ],
                if (empleado.telefono != null) ...[
                  const SizedBox(height: 12),
                  _buildInfoRow(
                    theme,
                    'Teléfono',
                    empleado.telefono!,
                    Icons.phone,
                  ),
                ],
                if (empleado.ultimaEvaluacion != null) ...[
                  const SizedBox(height: 12),
                  _buildInfoRow(
                    theme,
                    'Última Evaluación',
                    empleado.ultimaEvaluacion.toString().split(' ')[0],
                    Icons.star,
                  ),
                ],
              ],
            ),
          ),
          Divider(color: theme.border, height: 1),
          // Acciones
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    icon: Icon(Icons.edit, size: 18, color: theme.accent),
                    label: Text(
                      'Editar',
                      style: TextStyle(color: theme.accent),
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => EmpleadoForm(
                          empleado: empleado,
                          onSuccess: onRefresh,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextButton.icon(
                    icon: Icon(Icons.delete, size: 18, color: theme.error),
                    label: Text(
                      'Eliminar',
                      style: TextStyle(color: theme.error),
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Eliminar empleado'),
                          content: Text(
                              '¿Estás seguro de que deseas eliminar a ${empleado.nombre}?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Cancelar'),
                            ),
                            TextButton(
                              onPressed: () async {
                                await empleadoProvider
                                    .eliminarEmpleado(empleado.id);
                                if (context.mounted) {
                                  Navigator.pop(context);
                                  onRefresh?.call();
                                }
                              },
                              child: Text(
                                'Eliminar',
                                style: TextStyle(color: theme.error),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    AppTheme theme,
    String label,
    String value,
    IconData icon,
  ) {
    return Row(
      children: [
        Icon(icon, size: 16, color: theme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: theme.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: theme.textPrimary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
