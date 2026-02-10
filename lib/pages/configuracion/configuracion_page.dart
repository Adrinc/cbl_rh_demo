import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../helpers/constants.dart';
import '../../theme/theme.dart';
import '../../widgets/header/page_header.dart';

/// Página de Configuración del Sistema RRHH
class ConfiguracionPage extends StatefulWidget {
  const ConfiguracionPage({super.key});

  @override
  State<ConfiguracionPage> createState() => _ConfiguracionPageState();
}

class _ConfiguracionPageState extends State<ConfiguracionPage> {
  final _areasController = TextEditingController();
  final _puestosController = TextEditingController();
  final _competenciasController = TextEditingController();

  final List<String> areas = [
    'Tecnología e Innovación',
    'Recursos Humanos',
    'Ventas y Comercial',
    'Operaciones',
    'Finanzas',
    'Marketing',
    'Soporte al Cliente',
  ];

  final List<String> puestos = [
    'Desarrollador Senior',
    'Desarrollador Junior',
    'Gerente de Ventas',
    'Analista de RRHH',
    'Coordinador de Operaciones',
    'Especialista en Marketing',
    'Contador',
    'Ejecutivo de Atención al Cliente',
  ];

  final List<String> competencias = [
    'Liderazgo',
    'Trabajo en Equipo',
    'Habilidades Técnicas',
    'Comunicación',
    'Resolución de Problemas',
    'Innovación',
    'Orientación al Cliente',
    'Integridad',
  ];

  @override
  void dispose() {
    _areasController.dispose();
    _puestosController.dispose();
    _competenciasController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    return SingleChildScrollView(
      child: Column(
        children: [
          // Header
          const PageHeader(
            titulo: 'Configuración del Sistema',
            subtitulo: 'Parámetros, políticas y ajustes de RRHH',
          ),
          // Contenido principal
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 24,
              vertical: isMobile ? 16 : 24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Sección de Áreas/Departamentos
                _buildConfigSection(
                  theme,
                  Icons.domain,
                  'Áreas y Departamentos',
                  'Gestión de departamentos y unidades organizacionales',
                  _buildAreasContent(theme),
                  isEditable: true,
                ),
                const SizedBox(height: 28),
                // Sección de Puestos
                _buildConfigSection(
                  theme,
                  Icons.work,
                  'Puestos y Posiciones',
                  'Catálogo de posiciones disponibles en la empresa',
                  _buildPuestosContent(theme),
                  isEditable: true,
                ),
                const SizedBox(height: 28),
                // Sección de Competencias
                _buildConfigSection(
                  theme,
                  Icons.assessment,
                  'Competencias para Evaluaciones',
                  'Definición de competencias de evaluación de desempeño',
                  _buildCompetenciasContent(theme),
                  isEditable: true,
                ),
                const SizedBox(height: 28),
                // Sección Horarios Estándar
                _buildConfigSection(
                  theme,
                  Icons.schedule,
                  'Horarios Estándar',
                  'Configuración de jornadas laborales',
                  _buildHorariosContent(theme),
                  isEditable: true,
                ),
                const SizedBox(height: 28),
                // Sección Vacaciones
                _buildConfigSection(
                  theme,
                  Icons.beach_access,
                  'Política de Vacaciones',
                  'Días anuales y gestión de períodos',
                  _buildVacacionesContent(theme),
                  isEditable: false,
                ),
                const SizedBox(height: 28),
                // Sección Roles y Permisos (Locked)
                _buildConfigSection(
                  theme,
                  Icons.security,
                  'Roles y Permisos',
                  'Control de acceso y permisos del sistema',
                  _buildRolesContent(theme),
                  isEditable: false,
                  isLocked: true,
                ),
                const SizedBox(height: 28),
                // Sección Integraciones
                _buildConfigSection(
                  theme,
                  Icons.integration_instructions,
                  'Integraciones Externas',
                  'Conexión con sistemas externos y servicios',
                  _buildIntegracionesContent(theme),
                  isEditable: false,
                  isLocked: true,
                ),
                const SizedBox(height: 28),
                // Sección Nómina
                _buildConfigSection(
                  theme,
                  Icons.attach_money,
                  'Configuración de Nómina',
                  'Parámetros de procesamiento de nómina (Información Sensible)',
                  _buildNominaContent(theme),
                  isEditable: false,
                  isLocked: true,
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfigSection(
    AppTheme theme,
    IconData icon,
    String titulo,
    String descripcion,
    Widget content, {
    bool isEditable = false,
    bool isLocked = false,
  }) {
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
      child: Column(
        children: [
          // Header de la sección
          Container(
            decoration: BoxDecoration(
              color: theme.background,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(11),
                topRight: Radius.circular(11),
              ),
              border: Border(
                bottom: BorderSide(color: theme.border),
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(icon, color: theme.primary, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titulo,
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: theme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        descripcion,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: theme.textSecondary,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isLocked)
                  Icon(Icons.lock, size: 20, color: theme.warning)
                else if (isEditable)
                  Icon(Icons.edit, size: 20, color: theme.success),
              ],
            ),
          ),
          // Contenido
          Padding(
            padding: const EdgeInsets.all(16),
            child: content,
          ),
        ],
      ),
    );
  }

  Widget _buildAreasContent(AppTheme theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: areas
              .map(
                (area) => Chip(
                  label: Text(area),
                  backgroundColor: theme.primary.withOpacity(0.1),
                  labelStyle: TextStyle(color: theme.primary),
                  onDeleted: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('No se puede eliminar: $area'),
                        backgroundColor: theme.warning,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _areasController,
                decoration: InputDecoration(
                  hintText: 'Nueva área...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Área agregada correctamente'),
                    backgroundColor: theme.success,
                  ),
                );
                _areasController.clear();
              },
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPuestosContent(AppTheme theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: puestos
              .map(
                (puesto) => Chip(
                  label: Text(puesto),
                  backgroundColor: theme.success.withOpacity(0.1),
                  labelStyle: TextStyle(color: theme.success),
                  onDeleted: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('No se puede eliminar: $puesto'),
                        backgroundColor: theme.warning,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _puestosController,
                decoration: InputDecoration(
                  hintText: 'Nuevo puesto...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Puesto agregado correctamente'),
                    backgroundColor: theme.success,
                  ),
                );
                _puestosController.clear();
              },
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCompetenciasContent(AppTheme theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: competencias
              .map(
                (comp) => Chip(
                  label: Text(comp),
                  backgroundColor: theme.accent.withOpacity(0.1),
                  labelStyle: TextStyle(color: theme.accent),
                  onDeleted: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('No se puede eliminar: $comp'),
                        backgroundColor: theme.warning,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _competenciasController,
                decoration: InputDecoration(
                  hintText: 'Nueva competencia...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Competencia agregada correctamente'),
                    backgroundColor: theme.success,
                  ),
                );
                _competenciasController.clear();
              },
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHorariosContent(AppTheme theme) {
    return Container(
      decoration: BoxDecoration(
        color: theme.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.border),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          _buildConfigRow(
            theme,
            Icons.schedule,
            'Jornada Estándar',
            '08:00 AM - 05:00 PM',
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: theme.border),
          const SizedBox(height: 12),
          _buildConfigRow(
            theme,
            Icons.access_time,
            'Descanso Almuerzo',
            '12:00 PM - 01:00 PM',
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: theme.border),
          const SizedBox(height: 12),
          _buildConfigRow(
            theme,
            Icons.timer,
            'Tolerancia Entrada',
            '10 minutos',
          ),
        ],
      ),
    );
  }

  Widget _buildVacacionesContent(AppTheme theme) {
    return Container(
      decoration: BoxDecoration(
        color: theme.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.border),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          _buildConfigRow(
            theme,
            Icons.calendar_month,
            'Días de Vacaciones Anuales',
            '15 días',
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: theme.border),
          const SizedBox(height: 12),
          _buildConfigRow(
            theme,
            Icons.event,
            'Días Feriados Año 2026',
            '12 días',
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: theme.border),
          const SizedBox(height: 12),
          _buildConfigRow(
            theme,
            Icons.check_circle,
            'Período de Acumulación',
            'Enero - Diciembre',
          ),
        ],
      ),
    );
  }

  Widget _buildRolesContent(AppTheme theme) {
    return Container(
      decoration: BoxDecoration(
        color: theme.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.border),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          _buildConfigRowLocked(
            theme,
            Icons.admin_panel_settings,
            'Administrador',
            'Acceso total al sistema',
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: theme.border),
          const SizedBox(height: 12),
          _buildConfigRowLocked(
            theme,
            Icons.person,
            'Gerente de Área',
            'Gestión de su equipo',
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: theme.border),
          const SizedBox(height: 12),
          _buildConfigRowLocked(
            theme,
            Icons.group,
            'Empleado',
            'Ver datos propios',
          ),
        ],
      ),
    );
  }

  Widget _buildIntegracionesContent(AppTheme theme) {
    return Column(
      children: [
        _buildIntegrationCard(
          theme,
          Icons.cloud_upload,
          'Sistema de Nómina Externa',
          'No conectado',
          false,
        ),
        const SizedBox(height: 12),
        _buildIntegrationCard(
          theme,
          Icons.email,
          'Mailbox para Notificaciones',
          'Próximamente',
          false,
        ),
        const SizedBox(height: 12),
        _buildIntegrationCard(
          theme,
          Icons.calendar_today,
          'Calendario Compartido',
          'Próximamente',
          false,
        ),
      ],
    );
  }

  Widget _buildNominaContent(AppTheme theme) {
    return Container(
      decoration: BoxDecoration(
        color: theme.error.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: theme.error.withOpacity(0.3),
        ),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Icon(
            Icons.lock,
            size: 20,
            color: theme.error,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Información Altamente Sensible',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: theme.error,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Solo administradores con permisos especiales pueden acceder a la configuración de nómina. Contacte al administrador del sistema.',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: theme.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfigRow(
    AppTheme theme,
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: theme.primary),
            const SizedBox(width: 10),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: theme.textSecondary,
              ),
            ),
          ],
        ),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: theme.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildConfigRowLocked(
    AppTheme theme,
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: theme.neutral),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: theme.textSecondary,
                  ),
                ),
                Text(
                  value,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    color: theme.textDisabled,
                  ),
                ),
              ],
            ),
          ],
        ),
        Icon(Icons.lock, size: 16, color: theme.warning),
      ],
    );
  }

  Widget _buildIntegrationCard(
    AppTheme theme,
    IconData icon,
    String nombre,
    String estado,
    bool conectado,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: theme.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: conectado ? theme.success.withOpacity(0.3) : theme.border,
        ),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: theme.neutral),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nombre,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: theme.textPrimary,
                  ),
                ),
                Text(
                  estado,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    color: theme.textDisabled,
                  ),
                ),
              ],
            ),
          ),
          if (conectado)
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: theme.success,
                borderRadius: BorderRadius.circular(4),
              ),
            )
          else
            Icon(Icons.lock, size: 16, color: theme.warning),
        ],
      ),
    );
  }
}
