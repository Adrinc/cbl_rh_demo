import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/theme.dart';

/// Editor visual de competencias con calificación de estrellas
class CompetenciasEditor extends StatefulWidget {
  final Map<String, int> competencias;
  final ValueChanged<Map<String, int>>? onChanged;

  const CompetenciasEditor({
    super.key,
    required this.competencias,
    this.onChanged,
  });

  @override
  State<CompetenciasEditor> createState() => _CompetenciasEditorState();
}

class _CompetenciasEditorState extends State<CompetenciasEditor> {
  late Map<String, int> competenciasActuales;

  final competenciasDisponibles = [
    'Liderazgo',
    'Trabajo en Equipo',
    'Habilidades Técnicas',
    'Comunicación',
    'Resolución de Problemas',
    'Iniciativa',
  ];

  @override
  void initState() {
    super.initState();
    competenciasActuales = {...widget.competencias};
    // Inicializar competencias faltantes en 0
    for (final comp in competenciasDisponibles) {
      competenciasActuales.putIfAbsent(
        _normalizarKey(comp),
        () => 0,
      );
    }
  }

  String _normalizarKey(String nombre) {
    return nombre.toLowerCase().replaceAll(' ', '_');
  }

  void _actualizarCalificacion(String nombre, int valor) {
    final key = _normalizarKey(nombre);
    setState(() {
      competenciasActuales[key] = valor;
    });
    widget.onChanged?.call(competenciasActuales);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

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
          Text(
            'Competencias Evaluadas',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: theme.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          ...competenciasDisponibles.map((competencia) {
            final key = _normalizarKey(competencia);
            final calificacion = competenciasActuales[key] ?? 0;

            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        competencia,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      Text(
                        calificacion == 0 ? 'Sin calificar' : '$calificacion/5',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: calificacion == 0
                              ? theme.textDisabled
                              : theme.accent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Botones de estrellas
                  Row(
                    spacing: 8,
                    children: List.generate(5, (index) {
                      final estrella = index + 1;
                      final estaCalificada = estrella <= calificacion;

                      return GestureDetector(
                        onTap: () => _actualizarCalificacion(
                          competencia,
                          estaCalificada && calificacion == estrella ? 0 : estrella,
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: estaCalificada
                                ? theme.accent.withOpacity(0.1)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            estaCalificada
                                ? Icons.star
                                : Icons.star_outline,
                            color: estaCalificada ? theme.accent : theme.border,
                            size: 24,
                          ),
                        ),
                      );
                    }),
                  ),
                  // Tooltips de calificación
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Row(
                      spacing: 8,
                      children: [
                        Text(
                          'Bajo',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: theme.textDisabled,
                          ),
                        ),
                        const Expanded(child: SizedBox()),
                        Text(
                          'Alto',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: theme.textDisabled,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (competencia != competenciasDisponibles.last)
                    Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: Divider(color: theme.border, height: 1),
                    ),
                ],
              );
            );
          }).toList(),
        ],
      ),
    );
  }
}
