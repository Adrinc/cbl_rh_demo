// Gestión de Recursos Humanos Demo - Constants
// All configuration for the RRHH demo application

// Company Information
const String companyName = 'CBLuna';
const String companyFullName = 'CBLuna - Soluciones Empresariales';
const String companyTagline = 'Sistema de Gestión de Recursos Humanos';
const String companyWebsite = 'https://cbluna.com/';

// Theme configuration key
const String kThemeModeKey = '__theme_mode__';

// Responsive breakpoint (mobile < 768px)
const int mobileSize = 768;

// Demo information
const String demoVersion = '1.0.0';
const String demoTag = '🎮 Demo Interactiva';
const String demoDisclaimer = 'Datos simulados - Sin persistencia';
const int fiscalYear = 2026;

// Navigation Routes
class Routes {
  static const String dashboard = '/';
  static const String empleados = '/empleados';
  static const String asistencia = '/asistencia';
  static const String evaluaciones = '/evaluaciones';
  static const String reclutamiento = '/reclutamiento';
  static const String nomina = '/nomina';
  static const String reportes = '/reportes';
  static const String configuracion = '/configuracion';
}

// Sidebar Navigation Items
const List<Map<String, dynamic>> sidebarItems = [
  {
    'route': Routes.dashboard,
    'icon': 'home',
    'label': 'Dashboard RRHH',
    'description': 'Vista general del equipo',
  },
  {
    'route': Routes.empleados,
    'icon': 'people',
    'label': 'Empleados',
    'description': 'Gestión de personal',
  },
  {
    'route': Routes.asistencia,
    'icon': 'event_available',
    'label': 'Asistencia',
    'description': 'Control de horarios',
  },
  {
    'route': Routes.evaluaciones,
    'icon': 'star',
    'label': 'Evaluaciones',
    'description': 'Desempeño del equipo',
  },
  {
    'route': Routes.reclutamiento,
    'icon': 'work',
    'label': 'Reclutamiento',
    'description': 'Vacantes y candidatos',
  },
  {
    'route': Routes.nomina,
    'icon': 'attach_money',
    'label': 'Nómina',
    'description': 'Pagos y compensación',
  },
  {
    'route': Routes.reportes,
    'icon': 'assessment',
    'label': 'Reportes',
    'description': 'Análisis y estadísticas',
  },
  {
    'route': Routes.configuracion,
    'icon': 'settings',
    'label': 'Configuración',
    'description': 'Parámetros del sistema',
  },
];
