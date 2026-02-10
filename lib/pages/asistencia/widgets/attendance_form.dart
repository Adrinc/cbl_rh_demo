import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../models/models.dart';
import '../../../providers/asistencia_provider.dart';
import '../../../theme/theme.dart';

/// Formulario para registrar asistencia
class AttendanceForm extends StatefulWidget {
  final String empleadoId;
  final DateTime? fechaSeleccionada;
  final VoidCallback? onSuccess;

  const AttendanceForm({
    super.key,
    required this.empleadoId,
    this.fechaSeleccionada,
    this.onSuccess,
  });

  @override
  State<AttendanceForm> createState() => _AttendanceFormState();
}

class _AttendanceFormState extends State<AttendanceForm> {
  late DateTime fecha;
  late String tipoSeleccionado;
  late TimeOfDay? horaEntrada;
  late TimeOfDay? horaSalida;
  late int minutosRetraso;
  late TextEditingController notaController;
  final _formKey = GlobalKey<FormState>();

  final tipos = [
    'presente',
    'tarde',
    'falta',
    'justificada',
    'vacaciones',
    'incapacidad',
  ];

  @override
  void initState() {
    super.initState();
    fecha = widget.fechaSeleccionada ?? DateTime.now();
    tipoSeleccionado = 'presente';
    horaEntrada = null;
    horaSalida = null;
    minutosRetraso = 0;
    notaController = TextEditingController();
  }

  @override
  void dispose() {
    notaController.dispose();
    super.dispose();
  }

  void _guardarAsistencia() {
    if (!_formKey.currentState!.validate()) return;

    final asistenciaProvider = context.read<AsistenciaProvider>();

    final asistencia = Asistencia(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      empleadoId: widget.empleadoId,
      fecha: fecha,
      tipo: tipoSeleccionado,
      horaEntrada: horaEntrada,
      horaSalida: horaSalida,
      minutosRetraso: tipoSeleccionado == 'tarde' ? minutosRetraso : null,
      nota: notaController.text.isNotEmpty ? notaController.text : null,
    );

    asistenciaProvider.registrarAsistencia(asistencia);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text('Asistencia registrada: ${tipoSeleccionado.toUpperCase()}'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );

    widget.onSuccess?.call();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        constraints: const BoxConstraints(maxWidth: 500),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                decoration: BoxDecoration(
                  color: theme.primary,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Icon(Icons.event_available, color: Colors.white, size: 28),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Registrar Asistencia',
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Registra la asistencia del empleado',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              // Form
              Form(
                key: _formKey,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Fecha
                      Text(
                        'Fecha',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () async {
                          final selected = await showDatePicker(
                            context: context,
                            initialDate: fecha,
                            firstDate: DateTime(2026, 1, 1),
                            lastDate: DateTime(2026, 12, 31),
                          );
                          if (selected != null) {
                            setState(() => fecha = selected);
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: theme.border),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.calendar_today,
                                  size: 18, color: theme.primary),
                              const SizedBox(width: 10),
                              Text(
                                '${fecha.day}/${fecha.month}/${fecha.year}',
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: theme.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Tipo de asistencia
                      Text(
                        'Tipo de Asistencia',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: tipoSeleccionado,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: theme.border),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                        ),
                        items: tipos
                            .map((tipo) => DropdownMenuItem(
                                  value: tipo,
                                  child: Text(
                                    tipo[0].toUpperCase() + tipo.substring(1),
                                  ),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(
                              () => tipoSeleccionado = value ?? 'presente');
                        },
                      ),
                      const SizedBox(height: 16),
                      // Hora entrada (si es presente o tarde)
                      if (tipoSeleccionado == 'presente' ||
                          tipoSeleccionado == 'tarde')
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hora de Entrada',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: theme.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: () async {
                                final selected = await showTimePicker(
                                  context: context,
                                  initialTime: horaEntrada ?? TimeOfDay.now(),
                                );
                                if (selected != null) {
                                  setState(() => horaEntrada = selected);
                                }
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(color: theme.border),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.access_time,
                                        size: 18, color: theme.primary),
                                    const SizedBox(width: 10),
                                    Text(
                                      horaEntrada?.format(context) ?? '--:--',
                                      style: GoogleFonts.inter(
                                        fontSize: 14,
                                        color: theme.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      // Minutos de retraso (si es tarde)
                      if (tipoSeleccionado == 'tarde')
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Minutos de Retraso',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: theme.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              initialValue: minutosRetraso.toString(),
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                suffixText: 'min',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(color: theme.border),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  minutosRetraso = int.tryParse(value) ?? 0;
                                });
                              },
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      // Hora salida (opcional)
                      if (tipoSeleccionado == 'presente' ||
                          tipoSeleccionado == 'tarde')
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hora de Salida (Opcional)',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: theme.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: () async {
                                final selected = await showTimePicker(
                                  context: context,
                                  initialTime: horaSalida ?? TimeOfDay.now(),
                                );
                                if (selected != null) {
                                  setState(() => horaSalida = selected);
                                }
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(color: theme.border),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.access_time,
                                        size: 18, color: theme.primary),
                                    const SizedBox(width: 10),
                                    Text(
                                      horaSalida?.format(context) ?? '--:--',
                                      style: GoogleFonts.inter(
                                        fontSize: 14,
                                        color: theme.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      // Nota
                      Text(
                        'Nota (Opcional)',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: notaController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: 'Añade una nota si es necesario...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: theme.border),
                          ),
                          contentPadding: const EdgeInsets.all(12),
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Botones
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              'Cancelar',
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.w600,
                                color: theme.textSecondary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            onPressed: _guardarAsistencia,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: theme.success,
                              foregroundColor: Colors.white,
                              elevation: 0,
                            ),
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: Text(
                                'Guardar',
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
