import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/theme.dart';

/// Selector interactivo de período de nómina (mes/año)
class PeriodSelector extends StatefulWidget {
  final DateTime periodoActual;
  final ValueChanged<DateTime>? onPeriodoChanged;

  const PeriodSelector({
    super.key,
    required this.periodoActual,
    this.onPeriodoChanged,
  });

  @override
  State<PeriodSelector> createState() => _PeriodSelectorState();
}

class _PeriodSelectorState extends State<PeriodSelector> {
  late DateTime periodoSeleccionado;

  @override
  void initState() {
    super.initState();
    periodoSeleccionado = widget.periodoActual;
  }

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

  void _cambiarMes(int incremento) {
    final nuevoMes = periodoSeleccionado.month + incremento;
    final nuevoAno = periodoSeleccionado.year;

    DateTime nuevoPeriodo;

    if (nuevoMes > 12) {
      nuevoPeriodo = DateTime(nuevoAno + 1, 1, 1);
    } else if (nuevoMes < 1) {
      nuevoPeriodo = DateTime(nuevoAno - 1, 12, 1);
    } else {
      nuevoPeriodo = DateTime(nuevoAno, nuevoMes, 1);
    }

    setState(() => periodoSeleccionado = nuevoPeriodo);
    widget.onPeriodoChanged?.call(nuevoPeriodo);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width <= 768;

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
            'Período de Nómina',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: theme.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          // Selector de mes/año
          Container(
            decoration: BoxDecoration(
              color: theme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: theme.primary.withOpacity(0.3),
              ),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Botón mes anterior
                IconButton(
                  icon: Icon(Icons.chevron_left, color: theme.primary),
                  onPressed: () => _cambiarMes(-1),
                  tooltip: 'Mes anterior',
                ),
                // Mes y año
                Expanded(
                  child: Center(
                    child: Column(
                      children: [
                        Text(
                          _obtenerNombreMes(periodoSeleccionado.month),
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: theme.primary,
                          ),
                        ),
                        Text(
                          '${periodoSeleccionado.year}',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: theme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Botón mes siguiente
                IconButton(
                  icon: Icon(Icons.chevron_right, color: theme.primary),
                  onPressed: () => _cambiarMes(1),
                  tooltip: 'Mes siguiente',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Info adicional
          Row(
            children: [
              Icon(Icons.info_outlined, size: 14, color: theme.textSecondary),
              const SizedBox(width: 6),
              Text(
                'Nómina correspondiente a ${_obtenerNombreMes(periodoSeleccionado.month)} ${periodoSeleccionado.year}',
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: theme.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
