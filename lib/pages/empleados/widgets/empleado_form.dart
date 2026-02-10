import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../models/models.dart';
import '../../../providers/empleado_provider.dart';
import '../../../theme/theme.dart';

/// Formulario para crear/editar empleados
class EmpleadoForm extends StatefulWidget {
  final Empleado? empleado; // Si es null = crear, si es set = editar
  final VoidCallback? onSuccess;

  const EmpleadoForm({
    super.key,
    this.empleado,
    this.onSuccess,
  });

  @override
  State<EmpleadoForm> createState() => _EmpleadoFormState();
}

class _EmpleadoFormState extends State<EmpleadoForm> {
  late TextEditingController nombreController;
  late TextEditingController apellidoController;
  late TextEditingController puestoController;
  late TextEditingController emailController;
  late TextEditingController telefonoController;
  late String areaSeleccionada;
  late String estadoSeleccionado;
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

  final estados = [
    'activo',
    'vacaciones',
    'incapacidad',
    'permiso',
    'evaluacion',
    'inactivo',
    'suspendido',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.empleado != null) {
      // Editar modo
      nombreController = TextEditingController(text: widget.empleado!.nombre);
      apellidoController =
          TextEditingController(text: widget.empleado!.apellido);
      puestoController = TextEditingController(text: widget.empleado!.puesto);
      emailController =
          TextEditingController(text: widget.empleado!.email ?? '');
      telefonoController =
          TextEditingController(text: widget.empleado!.telefono ?? '');
      areaSeleccionada = widget.empleado!.area;
      estadoSeleccionado = widget.empleado!.estado;
    } else {
      // Crear modo
      nombreController = TextEditingController();
      apellidoController = TextEditingController();
      puestoController = TextEditingController();
      emailController = TextEditingController();
      telefonoController = TextEditingController();
      areaSeleccionada = areas.first;
      estadoSeleccionado = 'activo';
    }
  }

  @override
  void dispose() {
    nombreController.dispose();
    apellidoController.dispose();
    puestoController.dispose();
    emailController.dispose();
    telefonoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width <= 768;
    final empleadoProvider = context.read<EmpleadoProvider>();

    return Dialog(
      backgroundColor: theme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        constraints: BoxConstraints(
          maxWidth: isMobile ? double.infinity : 600,
          maxHeight: double.infinity,
        ),
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Row(
                  children: [
                    Icon(
                      widget.empleado == null
                          ? Icons.person_add
                          : Icons.person_outline,
                      color: theme.primary,
                      size: 28,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.empleado == null
                                ? 'Nuevo Empleado'
                                : 'Editar Empleado',
                            style: GoogleFonts.inter(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: theme.textPrimary,
                            ),
                          ),
                          Text(
                            widget.empleado == null
                                ? 'Completa los datos del nuevo empleado'
                                : 'Actualiza la información del empleado',
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: theme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: theme.textSecondary),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Divider(color: theme.border),
                const SizedBox(height: 24),
                // Nombre y Apellido
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: nombreController,
                        decoration: _buildInputDecoration('Nombre', theme),
                        validator: (value) {
                          if (value?.isEmpty ?? true) return 'Campo requerido';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: apellidoController,
                        decoration: _buildInputDecoration('Apellido', theme),
                        validator: (value) {
                          if (value?.isEmpty ?? true) return 'Campo requerido';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Puesto
                TextFormField(
                  controller: puestoController,
                  decoration: _buildInputDecoration('Puesto', theme),
                  validator: (value) {
                    if (value?.isEmpty ?? true) return 'Campo requerido';
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                // Área
                DropdownButtonFormField<String>(
                  value: areaSeleccionada,
                  decoration: _buildInputDecoration('Área/Departamento', theme),
                  items: areas
                      .map((area) => DropdownMenuItem(
                            value: area,
                            child: Text(area),
                          ))
                      .toList(),
                  onChanged: (value) =>
                      setState(() => areaSeleccionada = value ?? areas.first),
                ),
                const SizedBox(height: 16),
                // Estado
                DropdownButtonFormField<String>(
                  value: estadoSeleccionado,
                  decoration: _buildInputDecoration('Estado', theme),
                  items: estados
                      .map((estado) => DropdownMenuItem(
                            value: estado,
                            child: Text(
                                estado[0].toUpperCase() + estado.substring(1)),
                          ))
                      .toList(),
                  onChanged: (value) =>
                      setState(() => estadoSeleccionado = value ?? 'activo'),
                ),
                const SizedBox(height: 16),
                // Email y Teléfono
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: emailController,
                        decoration: _buildInputDecoration('Email', theme),
                        keyboardType: TextInputType.emailAddress,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: telefonoController,
                        decoration: _buildInputDecoration('Teléfono', theme),
                        keyboardType: TextInputType.phone,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Divider(color: theme.border),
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
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: theme.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () async {
                        if (!_formKey.currentState!.validate()) return;

                        const id =
                            'emp_new'; // Simulado - en producción sería UUID
                        const fechaIngreso = DateTime(2026, 2, 10);

                        final nuevoEmpleado = Empleado(
                          id: widget.empleado?.id ?? id,
                          nombre: nombreController.text,
                          apellido: apellidoController.text,
                          foto: null,
                          puesto: puestoController.text,
                          area: areaSeleccionada,
                          fechaIngreso:
                              widget.empleado?.fechaIngreso ?? fechaIngreso,
                          estado: estadoSeleccionado,
                          email: emailController.text.isNotEmpty
                              ? emailController.text
                              : null,
                          telefono: telefonoController.text.isNotEmpty
                              ? telefonoController.text
                              : null,
                          ultimaEvaluacion: widget.empleado?.ultimaEvaluacion,
                          promedioEvaluacion:
                              widget.empleado?.promedioEvaluacion,
                          notas: widget.empleado?.notas,
                        );

                        if (widget.empleado == null) {
                          // Crear
                          await empleadoProvider.crearEmpleado(nuevoEmpleado);
                        } else {
                          // Actualizar
                          await empleadoProvider.actualizarEmpleado(
                            widget.empleado!.id,
                            nuevoEmpleado,
                          );
                        }

                        if (context.mounted) {
                          Navigator.pop(context);
                          widget.onSuccess?.call();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                widget.empleado == null
                                    ? 'Empleado creado correctamente'
                                    : 'Empleado actualizado correctamente',
                              ),
                              backgroundColor: theme.success,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        widget.empleado == null ? 'Crear' : 'Actualizar',
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration(String label, AppTheme theme) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: theme.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: theme.primary, width: 2),
      ),
      labelStyle: TextStyle(color: theme.textSecondary),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }
}
