import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../models/models.dart';
import '../../../providers/vacante_provider.dart';
import '../../../theme/theme.dart';

/// Formulario para crear/editar vacantes
class VacanteForm extends StatefulWidget {
  final Vacante? vacante; // null = crear, set = editar
  final VoidCallback? onSuccess;

  const VacanteForm({
    super.key,
    this.vacante,
    this.onSuccess,
  });

  @override
  State<VacanteForm> createState() => _VacanteFormState();
}

class _VacanteFormState extends State<VacanteForm> {
  late TextEditingController tituloController;
  late TextEditingController descripcionController;
  late TextEditingController requisitoController;
  late String areaSeleccionada;
  late String estadoSeleccionado;
  late List<String> requisitos;
  final _formKey = GlobalKey<FormState>();

  final areas = [
    'Tecnología e Innovación',
    'Recursos Humanos',
    'Ventas y Comercial',
    'Operaciones',
    'Finanzas',
    'Marketing',
    'Soporte al Cliente',
  ];

  final estadosVacante = ['abierta', 'en_proceso', 'cerrada', 'cancelada'];

  @override
  void initState() {
    super.initState();

    if (widget.vacante != null) {
      tituloController = TextEditingController(text: widget.vacante!.titulo);
      descripcionController =
          TextEditingController(text: widget.vacante!.descripcion);
      areaSeleccionada = widget.vacante!.area;
      estadoSeleccionado = widget.vacante!.estado;
      requisitos = [...widget.vacante!.requisitos];
    } else {
      tituloController = TextEditingController();
      descripcionController = TextEditingController();
      areaSeleccionada = areas.first;
      estadoSeleccionado = 'abierta';
      requisitos = [];
    }

    requisitoController = TextEditingController();
  }

  @override
  void dispose() {
    tituloController.dispose();
    descripcionController.dispose();
    requisitoController.dispose();
    super.dispose();
  }

  void _guardarVacante() {
    if (!_formKey.currentState!.validate()) return;

    final vacanteProvider = context.read<VacanteProvider>();

    final vacante = Vacante(
      id: widget.vacante?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      titulo: tituloController.text,
      area: areaSeleccionada,
      descripcion: descripcionController.text,
      estado: estadoSeleccionado,
      candidatosTotal: widget.vacante?.candidatosTotal ?? 0,
      fechaApertura: widget.vacante?.fechaApertura ?? DateTime.now(),
      fechaCierre: widget.vacante?.fechaCierre,
      requisitos: requisitos,
    );

    if (widget.vacante == null) {
      vacanteProvider.crearVacante(vacante);
    } else {
      vacanteProvider.actualizarVacante(vacante.id, vacante);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.vacante == null
              ? 'Vacante creada exitosamente'
              : 'Vacante actualizada exitosamente',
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
                  color: theme.primary,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Icon(Icons.work, color: Colors.white, size: 28),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.vacante == null
                              ? 'Nueva Vacante'
                              : 'Editar Vacante',
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Gestión de posición abierta',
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
                      // Título
                      Text(
                        'Título del Puesto',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: tituloController,
                        decoration: InputDecoration(
                          hintText: 'Ej: Desarrollador Senior',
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
                        validator: (value) =>
                            value?.isEmpty ?? true ? 'Ingresa el título' : null,
                      ),
                      const SizedBox(height: 16),
                      // Área
                      Text(
                        'Área',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: areaSeleccionada,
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
                        items: areas
                            .map((area) => DropdownMenuItem(
                                  value: area,
                                  child: Text(area),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(
                              () => areaSeleccionada = value ?? areas.first);
                        },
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
                        items: estadosVacante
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
                            () => estadoSeleccionado = value ?? 'abierta',
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      // Descripción
                      Text(
                        'Descripción',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: descripcionController,
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText: 'Descripción del puesto...',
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
                            ? 'Ingresa una descripción'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      // Requisitos
                      Text(
                        'Requisitos',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: requisitoController,
                              decoration: InputDecoration(
                                hintText: 'Ej: Experiencia en Flutter',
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
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton.icon(
                            onPressed: () {
                              if (requisitoController.text.isNotEmpty) {
                                setState(() {
                                  requisitos.add(requisitoController.text);
                                  requisitoController.clear();
                                });
                              }
                            },
                            icon: const Icon(Icons.add),
                            label: const Text('Añadir'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: theme.primary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Lista de requisitos
                      if (requisitos.isNotEmpty)
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: requisitos.asMap().entries.map((entry) {
                            final index = entry.key;
                            final req = entry.value;
                            return Container(
                              decoration: BoxDecoration(
                                color: theme.primary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: theme.primary.withOpacity(0.3),
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    req,
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: theme.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        requisitos.removeAt(index);
                                      });
                                    },
                                    child: Icon(Icons.close,
                                        size: 14, color: theme.primary),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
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
                            onPressed: _guardarVacante,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: theme.primary,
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
