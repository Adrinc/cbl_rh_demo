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
      planMejora: planMejoraController.text.isNotEmpty
          ? planMejoraController.text
          : null,
    );

    if (widget.evaluacion == null) {
      evaluacionProvider.crearEvaluacion(evaluacion);
    } else {
      evaluacionProvider.actualizarEvaluacion(evaluacion.id, evaluacion);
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
                      _buildEmpleadoSelector(theme, empleados),
                      const SizedBox(height: 16),
                      // Estado
                      Text(
                        'Estado de la Evaluación',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildEstadoSelector(theme),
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

  Widget _buildEmpleadoSelector(AppTheme theme, List<Empleado> empleados) {
    final empleadoActual = empleadoSeleccionado.isNotEmpty
        ? empleados.firstWhere(
            (e) => e.id == empleadoSeleccionado,
            orElse: () => empleados.first,
          )
        : null;

    return InkWell(
      onTap: () => _showEmpleadoDialog(context, theme, empleados),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(
            color: empleadoSeleccionado.isEmpty ? theme.error : theme.border,
          ),
          borderRadius: BorderRadius.circular(8),
          color: theme.surface,
        ),
        child: Row(
          children: [
            if (empleadoActual != null)
              if (empleadoActual.foto != null)
                CircleAvatar(
                  radius: 16,
                  backgroundImage: AssetImage(
                    'assets/images/avatares/${empleadoActual.foto}',
                  ),
                )
              else
                CircleAvatar(
                  radius: 16,
                  backgroundColor: theme.primary.withOpacity(0.1),
                  child: Icon(Icons.person, size: 18, color: theme.primary),
                )
            else
              CircleAvatar(
                radius: 16,
                backgroundColor: theme.error.withOpacity(0.1),
                child: Icon(Icons.person_add, size: 18, color: theme.error),
              ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                empleadoActual != null
                    ? '${empleadoActual.nombre} ${empleadoActual.apellido}'
                    : 'Selecciona un empleado',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: empleadoSeleccionado.isEmpty
                      ? theme.textDisabled
                      : theme.textPrimary,
                ),
              ),
            ),
            Icon(Icons.arrow_drop_down, color: theme.primary, size: 24),
          ],
        ),
      ),
    );
  }

  void _showEmpleadoDialog(
    BuildContext context,
    AppTheme theme,
    List<Empleado> empleados,
  ) {
    String searchQuery = '';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          final empleadosFiltrados = searchQuery.isEmpty
              ? empleados
              : empleados
                  .where((e) =>
                      '${e.nombre} ${e.apellido}'
                          .toLowerCase()
                          .contains(searchQuery.toLowerCase()) ||
                      e.puesto
                          .toLowerCase()
                          .contains(searchQuery.toLowerCase()) ||
                      e.area.toLowerCase().contains(searchQuery.toLowerCase()))
                  .toList();

          return Dialog(
            backgroundColor: theme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Container(
              width: 500,
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.7,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: theme.accent,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.people, color: Colors.white, size: 24),
                        const SizedBox(width: 12),
                        Text(
                          'Seleccionar Empleado',
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: Icon(Icons.close, color: Colors.white),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ],
                    ),
                  ),
                  // Buscador
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: TextField(
                      onChanged: (value) {
                        setDialogState(() => searchQuery = value);
                      },
                      decoration: InputDecoration(
                        hintText: 'Buscar por nombre, puesto o área...',
                        hintStyle: GoogleFonts.inter(
                          fontSize: 14,
                          color: theme.textDisabled,
                        ),
                        prefixIcon: Icon(Icons.search, color: theme.primary),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: theme.border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: theme.border),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              BorderSide(color: theme.primary, width: 2),
                        ),
                        filled: true,
                        fillColor: theme.background,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                  // Lista de empleados
                  Flexible(
                    child: empleadosFiltrados.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.search_off,
                                    size: 48,
                                    color: theme.textDisabled,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'No se encontraron empleados',
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      color: theme.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : ListView.separated(
                            shrinkWrap: true,
                            itemCount: empleadosFiltrados.length,
                            separatorBuilder: (context, index) => Divider(
                              height: 1,
                              color: theme.border,
                            ),
                            itemBuilder: (context, index) {
                              final empleado = empleadosFiltrados[index];
                              final isSelected =
                                  empleado.id == empleadoSeleccionado;

                              return ListTile(
                                selected: isSelected,
                                selectedTileColor:
                                    theme.primary.withOpacity(0.1),
                                onTap: () {
                                  setState(() {
                                    empleadoSeleccionado = empleado.id;
                                  });
                                  Navigator.of(context).pop();
                                },
                                leading: empleado.foto != null
                                    ? CircleAvatar(
                                        radius: 20,
                                        backgroundImage: AssetImage(
                                          'assets/images/avatares/${empleado.foto}',
                                        ),
                                      )
                                    : CircleAvatar(
                                        radius: 20,
                                        backgroundColor:
                                            theme.primary.withOpacity(0.1),
                                        child: Icon(
                                          Icons.person,
                                          size: 20,
                                          color: theme.primary,
                                        ),
                                      ),
                                title: Text(
                                  '${empleado.nombre} ${empleado.apellido}',
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                    color: theme.textPrimary,
                                  ),
                                ),
                                subtitle: Text(
                                  '${empleado.puesto} • ${empleado.area}',
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    color: theme.textSecondary,
                                  ),
                                ),
                                trailing: isSelected
                                    ? Icon(
                                        Icons.check_circle,
                                        color: theme.primary,
                                        size: 20,
                                      )
                                    : null,
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEstadoSelector(AppTheme theme) {
    Color getEstadoColor(String estado) {
      switch (estado) {
        case 'completada':
          return theme.success;
        case 'pendiente':
          return theme.warning;
        case 'programada':
          return theme.primary;
        default:
          return theme.neutral;
      }
    }

    IconData getEstadoIcon(String estado) {
      switch (estado) {
        case 'completada':
          return Icons.check_circle;
        case 'pendiente':
          return Icons.schedule;
        case 'programada':
          return Icons.calendar_today;
        default:
          return Icons.help_outline;
      }
    }

    final color = getEstadoColor(estadoSeleccionado);
    final icon = getEstadoIcon(estadoSeleccionado);

    return InkWell(
      onTap: () => _showEstadoDialog(context, theme),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: theme.border),
          borderRadius: BorderRadius.circular(8),
          color: theme.surface,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 20, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                estadoSeleccionado[0].toUpperCase() +
                    estadoSeleccionado.substring(1),
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: theme.textPrimary,
                ),
              ),
            ),
            Icon(Icons.arrow_drop_down, color: theme.primary, size: 24),
          ],
        ),
      ),
    );
  }

  void _showEstadoDialog(BuildContext context, AppTheme theme) {
    final estadosOpciones = [
      {
        'value': 'pendiente',
        'label': 'Pendiente',
        'icon': Icons.schedule,
        'descripcion': 'La evaluación está pendiente de realizar'
      },
      {
        'value': 'completada',
        'label': 'Completada',
        'icon': Icons.check_circle,
        'descripcion': 'La evaluación ha sido finalizada'
      },
      {
        'value': 'programada',
        'label': 'Programada',
        'icon': Icons.calendar_today,
        'descripcion': 'La evaluación está programada para una fecha futura'
      },
    ];

    Color getEstadoColor(String estado) {
      switch (estado) {
        case 'completada':
          return theme.success;
        case 'pendiente':
          return theme.warning;
        case 'programada':
          return theme.primary;
        default:
          return theme.neutral;
      }
    }

    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: theme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          width: 450,
          constraints: const BoxConstraints(maxHeight: 500),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: theme.accent,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.fact_check, color: Colors.white, size: 24),
                    const SizedBox(width: 12),
                    Text(
                      'Estado de la Evaluación',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(Icons.close, color: Colors.white),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ),
              // Lista de estados
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: const EdgeInsets.all(16),
                  itemCount: estadosOpciones.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final opcion = estadosOpciones[index];
                    final isSelected = estadoSeleccionado == opcion['value'];
                    final color = getEstadoColor(opcion['value'] as String);

                    return InkWell(
                      onTap: () {
                        setState(() {
                          estadoSeleccionado = opcion['value'] as String;
                        });
                        Navigator.of(context).pop();
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? color.withOpacity(0.1)
                              : theme.background,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected ? color : theme.border,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                opcion['icon'] as IconData,
                                size: 28,
                                color: color,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    opcion['label'] as String,
                                    style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w500,
                                      color: theme.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    opcion['descripcion'] as String,
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      color: theme.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (isSelected)
                              Icon(
                                Icons.check_circle,
                                color: color,
                                size: 28,
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
