import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../models/models.dart';
import '../../../providers/vacante_provider.dart';
import '../../../theme/theme.dart';

/// Lista de candidatos para una vacante específica
class CandidatoList extends StatefulWidget {
  final String vacanteId;
  final VoidCallback? onRefresh;

  const CandidatoList({
    super.key,
    required this.vacanteId,
    this.onRefresh,
  });

  @override
  State<CandidatoList> createState() => _CandidatoListState();
}

class _CandidatoListState extends State<CandidatoList> {
  String estadoFiltro = 'todos';

  final estados = [
    'revision',
    'entrevista_agendada',
    'entrevista_completada',
    'oferta_enviada',
    'contratado',
    'rechazado',
  ];

  Color _getEstadoColor(String estado, AppTheme theme) {
    switch (estado.toLowerCase()) {
      case 'revision':
        return theme.neutral;
      case 'entrevista_agendada':
        return theme.primary;
      case 'entrevista_completada':
        return theme.accent;
      case 'oferta_enviada':
        return theme.warning;
      case 'contratado':
        return theme.success;
      case 'rechazado':
        return theme.error;
      default:
        return theme.border;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final vacanteProvider = context.watch<VacanteProvider>();

    final candidatos =
        vacanteProvider.obtenerCandidatosVacante(widget.vacanteId);

    // Filtrar candidatos
    var candidatosFiltrados = candidatos;
    if (estadoFiltro != 'todos') {
      candidatosFiltrados =
          candidatos.where((c) => c.estado == estadoFiltro).toList();
    }

    return Column(
      children: [
        // Filtro
        Padding(
          padding: const EdgeInsets.all(16),
          child: DropdownButtonFormField<String>(
            value: estadoFiltro,
            decoration: InputDecoration(
              labelText: 'Filtrar por Estado',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: theme.border),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            ),
            items: [
              DropdownMenuItem(
                value: 'todos',
                child: const Text('Todos los Estados'),
              ),
              ...estados
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(
                          e.replaceAll('_', ' ')[0].toUpperCase() +
                              e.replaceAll('_', ' ').substring(1),
                        ),
                      ))
                  .toList(),
            ],
            onChanged: (value) {
              setState(() => estadoFiltro = value ?? 'todos');
            },
          ),
        ),
        // Lista
        Expanded(
          child: candidatosFiltrados.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.person_off,
                        size: 48,
                        color: theme.textDisabled,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'No hay candidatos',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: theme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: candidatosFiltrados.length,
                  padding: const EdgeInsets.all(16),
                  itemBuilder: (context, index) {
                    final candidato = candidatosFiltrados[index];
                    final estadoColor =
                        _getEstadoColor(candidato.estado, theme);

                    return Container(
                      decoration: BoxDecoration(
                        color: theme.background,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: theme.border),
                      ),
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Nombre y estado
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  candidato.nombre,
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: theme.textPrimary,
                                  ),
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: estadoColor.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: estadoColor,
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                child: Text(
                                  candidato.estado
                                      .replaceAll('_', ' ')
                                      .split(' ')
                                      .map((w) =>
                                          w[0].toUpperCase() + w.substring(1))
                                      .join(' '),
                                  style: GoogleFonts.inter(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: estadoColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          // Email y teléfono
                          Row(
                            children: [
                              Icon(Icons.email,
                                  size: 14, color: theme.textSecondary),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  candidato.email,
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    color: theme.textSecondary,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          if (candidato.telefono != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Row(
                                children: [
                                  Icon(Icons.phone,
                                      size: 14, color: theme.textSecondary),
                                  const SizedBox(width: 6),
                                  Text(
                                    candidato.telefono!,
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      color: theme.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          const SizedBox(height: 8),
                          // Fecha de aplicación
                          Text(
                            'Aplicó: ${candidato.fechaAplicacion.day}/${candidato.fechaAplicacion.month}/${candidato.fechaAplicacion.year}',
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: theme.textDisabled,
                            ),
                          ),
                          const SizedBox(height: 10),
                          // Botones de acción
                          Row(
                            spacing: 8,
                            children: [
                              OutlinedButton.icon(
                                onPressed: () {
                                  _showEstadoOptions(
                                    context,
                                    theme,
                                    candidato,
                                    vacanteProvider,
                                  );
                                },
                                icon: const Icon(Icons.edit, size: 14),
                                label: const Text('Cambiar Estado'),
                                style: OutlinedButton.styleFrom(
                                  backgroundColor:
                                      theme.primary.withOpacity(0.05),
                                  side: BorderSide(color: theme.primary),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                ),
                              ),
                              if (candidato.notas != null &&
                                  candidato.notas!.isNotEmpty)
                                Tooltip(
                                  message: candidato.notas!,
                                  child: Icon(
                                    Icons.notes,
                                    size: 16,
                                    color: theme.accent,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  void _showEstadoOptions(
    BuildContext context,
    AppTheme theme,
    Candidato candidato,
    VacanteProvider provider,
  ) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Cambiar Estado',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: theme.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              ...estados
                  .map((estado) => ListTile(
                        title: Text(
                          estado.replaceAll('_', ' ')[0].toUpperCase() +
                              estado.replaceAll('_', ' ').substring(1),
                        ),
                        selected: candidato.estado == estado,
                        selectedTileColor:
                            _getEstadoColor(estado, theme).withOpacity(0.1),
                        onTap: () {
                          final candidatoActualizado = Candidato(
                            id: candidato.id,
                            vacanteId: candidato.vacanteId,
                            nombre: candidato.nombre,
                            email: candidato.email,
                            telefono: candidato.telefono,
                            estado: estado,
                            fechaAplicacion: candidato.fechaAplicacion,
                            cv: candidato.cv,
                            notas: candidato.notas,
                          );
                          provider.actualizarCandidato(
                            candidato.id,
                            candidatoActualizado,
                          );
                          Navigator.pop(context);
                          widget.onRefresh?.call();
                        },
                      ))
                  .toList(),
            ],
          ),
        ),
      ),
    );
  }
}
