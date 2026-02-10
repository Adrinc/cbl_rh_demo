import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../models/models.dart';
import '../../../providers/evaluacion_provider.dart';
import '../../../providers/empleado_provider.dart';
import '../../../theme/theme.dart';
import 'competencias_editor.dart';

/// Formulario para crear/editar evaluaciones de desempeño
class EvaluacionForm extends StatefulWidget {
  final Evaluacion? evaluacion; // null = crear, set = editar
  final VoidCallback? onSuccess;

  const EvaluacionForm({
    super.key,
    this.evaluacion,
    this.onSuccess,
  });

  @override
  State<EvaluacionForm> createState() => _EvaluacionFormState();
}

class _EvaluacionFormState extends State<EvaluacionForm> {
  late String empleadoSeleccionado;
  late String estadoSeleccionado;
  late TextEditingController comentarioController;
  late TextEditingController evaluadorController;
  late TextEditingController planMejoraController;
  late Map<String, int> competenciasActuales;
  final _formKey = GlobalKey<FormState>();

  final estados = ['pendiente', 'completada', 'programada'];

  @override
  void initState() {
    super.initState();

    if (widget.evaluacion != null) {
      empleadoSeleccionado = widget.evaluacion!.empleadoId;
      estadoSeleccionado = widget.evaluacion!.estado;
      comentarioController = TextEditingController(
        text: widget.evaluacion!.comentario,
      );
      evaluadorController = TextEditingController(
        text: widget.evaluacion!.evaluador,
      );
      planMejoraController = TextEditingController(
        text: widget.evaluacion!.planMejora ?? '',
      );
      competenciasActuales = {...widget.evaluacion!.competencias};
    } else {
      empleadoSeleccionado = '';
      estadoSeleccionado = 'pendiente';
      comentarioController = TextEditingController();
      evaluadorController = TextEditingController();
      planMejoraController = TextEditingController();
      competenciasActuales = {};
    }
  }

  @override
  void dispose() {
    comentarioController.dispose();
    evaluadorController.dispose();
    planMejoraController.dispose();
    super.dispose();
  }

  void _guardarEvaluacion() {
    if (!_formKey.currentState!.validate()) return;

    final evaluacionProvider = context.read<EvaluacionProvider>();

    // Calcular promedio general
    final valores = competenciasActuales.values.toList();
    final promedioGeneral = valores.isNotEmpty
        ? valores.reduce((a, b) => a + b) / valores.length
        : 0.0;

    final evaluacion = Evaluacion(
      id: widget.evaluacion?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      empleadoId: empleadoSeleccionado,
      fecha: widget.evaluacion?.fecha ?? DateTime.now(),
      competencias: competenciasActuales,
      comentario: comentarioController.text,
      evaluador: evaluadorController.text,
      estado: estadoSeleccionado,
      promedioGeneral: promedioGeneral,
      planMejora: planMejoraController.text.isNotEmpty
          ? planMejoraController.text
          : null,
    );

    if (widget.evaluacion == null) {
      evaluacionProvider.crearEvaluacion(evaluacion);
    } else {
      evaluacionProvider.actualizarEvaluacion(evaluacion);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.evaluacion == null
              ? 'Evaluación creada exitosamente'
              : 'Evaluación actualizada exitosamente',
        ),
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
    final empleadoProvider = context.watch<EmpleadoProvider>();
    final empleados = empleadoProvider.empleados;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        constraints: const BoxConstraints(maxWidth: 600),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                decoration: BoxDecoration(
                  color: theme.accent,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Icon(Icons.star_rounded, color: Colors.white, size: 28),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.evaluacion == null
                              ? 'Nueva Evaluación'
                              : 'Editar Evaluación',
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Evaluación de desempeño completa',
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
                      // Empleado
                      Text(
                        'Empleado',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: empleadoSeleccionado.isNotEmpty
                            ? empleadoSeleccionado
                            : null,
                        decoration: InputDecoration(
                          hintText: 'Selecciona un empleado',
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
                        items: empleados
                            .map((emp) => DropdownMenuItem(
                                  value: emp.id,
                                  child: Text('${emp.nombre} ${emp.apellido}'),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() => empleadoSeleccionado = value ?? '');
                        },
                        validator: (value) => value == null || value.isEmpty
                            ? 'Selecciona un empleado'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      // Estado
                      Text(
                        'Estado',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: estadoSeleccionado,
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
                        items: estados
                            .map((estado) => DropdownMenuItem(
                                  value: estado,
                                  child: Text(
                                    estado[0].toUpperCase() +
                                        estado.substring(1),
                                  ),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(
                            () => estadoSeleccionado = value ?? 'pendiente',
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      // Evaluador
                      Text(
                        'Evaluador (Nombre)',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: evaluadorController,
                        decoration: InputDecoration(
                          hintText: 'Nombre del evaluador',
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
                        validator: (value) => value?.isEmpty ?? true
                            ? 'Ingresa el nombre del evaluador'
                            : null,
                      ),
                      const SizedBox(height: 20),
                      // Editor de competencias
                      CompetenciasEditor(
                        competencias: competenciasActuales,
                        onChanged: (competencias) {
                          setState(() {
                            competenciasActuales = competencias;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                      // Comentarios
                      Text(
                        'Comentarios Generales',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: comentarioController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: 'Añade observaciones sobre el desempeño...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: theme.border),
                          ),
                          contentPadding: const EdgeInsets.all(12),
                        ),
                        validator: (value) => value?.isEmpty ?? true
                            ? 'Ingresa comentarios'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      // Plan de mejora
                      ExpansionTile(
                        title: Text(
                          'Plan de Mejora (Opcional)',
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: theme.textPrimary,
                          ),
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: TextFormField(
                              controller: planMejoraController,
                              maxLines: 4,
                              decoration: InputDecoration(
                                hintText:
                                    'Describe el plan de mejora e hitos...',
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
                          ),
                        ],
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
                            onPressed: _guardarEvaluacion,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: theme.accent,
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
