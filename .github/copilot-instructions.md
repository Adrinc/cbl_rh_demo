# Copilot Instructions for HR Management System Demo

## ⚠️ REGLA CRÍTICA - NUNCA EJECUTAR EN WINDOWS
**NUNCA ejecutar la aplicación en Windows con `flutter run -d windows`.**
**Esta es una aplicación WEB. Siempre usar Chrome: `flutter run -d chrome`**
**NO usar: `flutter run -d windows`, `flutter run -d macos`, `flutter run -d linux`**

## Project Overview
**Demo de Gestión de Recursos Humanos** is a cross-platform Flutter demo application (Web, Windows, iOS, Android, macOS, Linux) showcasing a professional HR management system for employee administration, attendance tracking, performance evaluations, and recruitment. Built with Provider state management, responsive design, PlutoGrid tables (desktop), Syncfusion charts, and elegant UI components. **This is a pure demo application with hardcoded data - NO backend connections, NO authentication, NO data persistence.**

**Purpose**: Demonstrate CBLuna's capabilities in creating sophisticated HR management systems for internal people operations, time tracking, performance management, and human capital analytics.

**Demo Context**: A professional company managing 50-60 employees seeking to maintain order, control time, make fair decisions, and optimize human resources during the fiscal year 2026.

## Architecture Patterns

### Page Structure & Modularity
- **Page Organization**: Each page has its own folder under `lib/pages/`
- **Page-Specific Widgets**: Each page folder contains its own `widgets/` subfolder for modular components
  - Example: `lib/pages/empleados/widgets/empleado_form.dart`, `lib/pages/dashboard/widgets/attendance_chart.dart`
  - This keeps pages under 700 lines by extracting complex components
- **Global Widgets**: Shared components (Sidebar, Header, Navbar) live in `lib/widgets/`
- **Folder Structure**:
  - `lib/pages/dashboard/` → `dashboard_page.dart` + `widgets/` subfolder
  - `lib/pages/empleados/` → `empleados_page.dart` + `widgets/` subfolder
  - `lib/widgets/` → Sidebar, Header, Navbar (used across all pages)
- **Navigation**: No transition animations when switching pages via sidebar (use `NoTransitionPage` or `pageBuilder` with zero duration)

### State Management
- **Provider Pattern**: Uses `provider: ^6.1.1` for dependency injection and state management
- **Key Providers** (in `lib/providers/`):
  - `NavigationProvider()`: Handles navigation between pages
  - `ThemeProvider()`: Manages light/dark mode toggle
  - `EmpleadoProvider()`: Manages employee CRUD operations (in-memory)
  - `AsistenciaProvider()`: Manages attendance and schedules
  - `EvaluacionProvider()`: Manages performance evaluations
  - `VacanteProvider()`: Manages recruitment and job postings
  - `NominaProvider()`: Manages payroll information (read-only demo)
  - Demo-specific providers for temporary UI state only
- **Setup**: Providers are registered in `main()` via `MultiProvider` before app initialization
- Reference: [lib/main.dart](lib/main.dart)

### Routing
- **Router**: `go_router: ^14.8.1` for declarative navigation
- **Key Config**: Single router file at [lib/router/router.dart](lib/router/router.dart)
- **URL Strategy**: Uses `url_strategy: ^0.2.0` to remove `#` from web URLs (configured in `main()`)
- **No Authentication**: Direct access to all pages - no login required
- **No Transition Animations**: Use `NoTransitionPage` or custom `pageBuilder` with `Duration.zero` for instant page switching
- **Navigation Implementation**:
  - **Sidebar (Desktop)**: Uses `context.go(route)` + `navigationProvider.setCurrentRoute(route)` in `SidebarItem`
  - **Mobile Navbar (Drawer)**: Uses `context.go(route)` + `Navigator.of(context).pop()` to close drawer after navigation
  - **CRITICAL**: Always use BOTH `context.go()` for actual navigation AND provider update for UI state sync
- Routes:
  - `/` → Dashboard RRHH (landing page with employee KPIs and charts)
  - `/empleados` → Gestión de Empleados (PlutoGrid on desktop, Cards on mobile)
  - `/asistencia` → Asistencia y Horarios (calendar view with attendance tracking)
  - `/evaluaciones` → Evaluaciones de Desempeño (performance reviews)
  - `/reclutamiento` → Reclutamiento (job postings and candidates)
  - `/nomina` → Nómina y Pagos (payroll overview - sensitive data)
  - `/reportes` → Reportes (HR analytics and reports)
  - `/configuracion` → Configuración (system settings)
  - External redirect: Exit button opens `https://cbluna.com/` in same window

### Theme System
- **Corporate Professional Theme**: Enterprise HR software aesthetic (institutional yet human)
- **Color Palette**:
  - **Light Mode**:
    - Primary: `#1E40AF` (Deep institutional blue - trust/structure)
    - Primary Hover: `#2563EB`
    - Secondary: `#10B981` (Emerald green - wellness/active status)
    - Secondary Hover: `#059669`
    - Accent: `#8B5CF6` (Purple - talent/evaluations)
    - Success: `#10B981` (Green - approved/present)
    - Warning: `#F59E0B` (Amber - review/late)
    - Error: `#EF4444` (Red - absent/inactive)
    - Neutral: `#64748B` (Gray - pending)
    - Background: `#F8FAFC` (Light gray)
    - Surface: `#FFFFFF` (White)
    - Border: `#E5E7EB` (Light border)
    - Text Primary: `#0F172A` (Dark blue-gray)
    - Text Secondary: `#475569` (Medium gray)
    - Text Disabled: `#94A3B8` (Light gray)
  - **Dark Mode**:
    - Primary: `#3B82F6` (Bright blue)
    - Primary Hover: `#60A5FA`
    - Secondary: `#34D399` (Light emerald)
    - Secondary Hover: `#10B981`
    - Accent: `#A78BFA` (Light purple)
    - Success: `#34D399`
    - Warning: `#FBBF24`
    - Error: `#F87171`
    - Neutral: `#94A3B8`
    - Background: `#0F172A` (Deep dark blue)
    - Surface: `#1E293B` (Slate)
    - Border: `#334155` (Dark border)
    - Text Primary: `#F1F5F9` (Off-white)
    - Text Secondary: `#94A3B8` (Light gray)
    - Text Disabled: `#64748B` (Muted gray)
- **Color Usage Rules**:
  - **Blue** = Trust, structure, navigation, primary actions
  - **Green** = Wellness, active status, positive actions
  - **Purple** = Talent, evaluations, special achievements
  - **Gray** = Neutral, pending states
  - **Amber** = Attention needed, review required
  - **Red** = Inactive, absent, errors
- **Toggle Location**: Theme toggle button ONLY in `PageHeader` (removed from Sidebar and MobileNavbar to avoid duplicates)
- **Theme Connection**: `ThemeProvider` connected to `MaterialApp.router` via `context.watch<ThemeProvider>()` in `main.dart`
- **Storage**: Theme preference saved via `SharedPreferences` under key `__theme_mode__`
- **Font**: Uses `google_fonts: ^6.2.1` with Inter font (institutional, clean, humanized)
- **Design Elements**: 
  - Rounded borders (8-12px)
  - Elevation/shadows for depth: `BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, 4))`
  - Bold text for emphasis
  - Zebra striping in tables
  - Status badges with icons
  - Avatar circles for employees

### AI Chatbot Integration (Simulated)
- **Header Button**: Icon button in PageHeader that simulates AI assistant capability
- **Icon**: `Icons.psychology_outlined` or `Icons.smart_toy_outlined` (AI assistance icon)
- **Behavior**: Opens a dialog/bottom sheet with informational message
- **Message Content**: "Este sistema puede integrar un asistente de IA para responder preguntas sobre gestión de personal, análisis de desempeño, recomendaciones de capacitación y decisiones de recursos humanos en tiempo real."
- **Purpose**: Demonstrate potential AI integration without actual implementation
- **Visual**: Subtle pulse animation on icon to draw attention

### Data Layer (Mock/Hardcoded)
- **Mock Data**: All data in [lib/data/mock_data.dart](lib/data/mock_data.dart)
  - **Empleados**: 50-60 sample employees with varied states
    - 75% active employees (different areas/positions)
    - 10% on vacation or leave
    - 10% in evaluation period
    - 5% inactive or suspended
  - **Asistencias**: Daily attendance records for current month
    - 80% present/on-time
    - 10% late arrivals
    - 5% justified absences
    - 5% unjustified absences
  - **Evaluaciones**: 20-30 performance evaluations (completed/pending)
  - **Vacantes**: 5-8 open positions with candidates
  - **Candidatos**: 15-20 candidates in different recruitment stages
  - **Nómina**: Payroll info (highly summarized, no individual amounts)
  - **Exercise Info**: Fiscal year 2026 (January-December)
  - **Avatares**: Employee photos stored in `assets/images/avatares/`
- **Date Formats**: Spanish locale ("3 de enero del 2026")
- **Temporal Persistence**: Users can create/edit/delete records during session
- **No Real Persistence**: All changes lost on page refresh/app restart
- **No Backend**: Zero API calls, zero database queries, pure in-memory operations
- **Models**: Simplified models in [lib/models/](lib/models/)

### Data Models

```dart
// Empleado (Employee)
class Empleado {
  final String id;
  final String nombre;
  final String apellido;
  final String? foto; // Path to avatar in assets/images/avatares/
  final String puesto;
  final String area; // 'TI', 'RRHH', 'Ventas', 'Operaciones', etc.
  final DateTime fechaIngreso;
  final String estado; // 'activo' | 'vacaciones' | 'incapacidad' | 'permiso' | 'evaluacion' | 'inactivo' | 'suspendido'
  final String? email;
  final String? telefono;
  final DateTime? ultimaEvaluacion;
  final double? promedioEvaluacion; // 1.0-5.0 stars
  final String? notas;
}

// Asistencia (Attendance)
class Asistencia {
  final String id;
  final String empleadoId;
  final DateTime fecha;
  final String tipo; // 'presente' | 'tarde' | 'falta' | 'justificada' | 'vacaciones' | 'incapacidad'
  final TimeOfDay? horaEntrada;
  final TimeOfDay? horaSalida;
  final String? nota;
  final int? minutosRetraso;
}

// Evaluacion (Performance Evaluation)
class Evaluacion {
  final String id;
  final String empleadoId;
  final DateTime fecha;
  final Map<String, int> competencias; // 'liderazgo': 4, 'trabajo_equipo': 5, 'tecnico': 3, etc. (1-5 stars)
  final String comentario;
  final String evaluador; // Nombre del evaluador
  final String estado; // 'pendiente' | 'completada' | 'programada'
  final double promedioGeneral; // Average of all competencias
  final String? planMejora;
}

// Vacante (Job Opening)
class Vacante {
  final String id;
  final String titulo;
  final String area;
  final String descripcion;
  final String estado; // 'abierta' | 'en_proceso' | 'cerrada' | 'cancelada'
  final int candidatosTotal;
  final DateTime fechaApertura;
  final DateTime? fechaCierre;
  final List<String> requisitos;
}

// Candidato (Candidate)
class Candidato {
  final String id;
  final String vacanteId;
  final String nombre;
  final String email;
  final String? telefono;
  final String estado; // 'revision' | 'entrevista_agendada' | 'entrevista_completada' | 'oferta_enviada' | 'contratado' | 'rechazado'
  final DateTime fechaAplicacion;
  final String? cv; // Path to CV (simulated)
  final String? notas;
}

// Nomina (Payroll - simplified)
class Nomina {
  final String id;
  final DateTime periodo; // Month/year
  final String estado; // 'calculada' | 'pendiente' | 'pagada'
  final int empleadosTotal;
  final DateTime? fechaPago;
}

// Area (Department)
class Area {
  final String id;
  final String nombre;
  final String responsable; // Nombre del responsable
  final int empleadosCount;
}
```

### Sample Employee Names & Areas (Fictional)
```
Áreas:
- Tecnología e Innovación (TI)
- Recursos Humanos (RRHH)
- Ventas y Comercial
- Operaciones
- Finanzas
- Marketing
- Soporte al Cliente

Puestos ejemplo:
- Desarrollador Senior
- Gerente de Ventas
- Analista de RRHH
- Coordinador de Operaciones
- Especialista en Marketing
- Contador
- Ejecutivo de Atención al Cliente
```

## Project Structure

```
lib/
├── main.dart                    # App entry, MultiProvider setup
├── data/                        # Mock/hardcoded data
│   └── mock_data.dart           # Central data hub (all mock data)
├── functions/                   # Pure utility functions
│   ├── date_format.dart         # "3 de enero del 2026" formatting
│   ├── date_time_format.dart    # Full date/time formatting
│   ├── month_name.dart          # Month names in Spanish
│   └── ...other utilities
├── helpers/                     # Shared utilities and constants
│   ├── constants.dart           # Breakpoints (mobileSize = 768), routes
│   ├── globals.dart             # Global keys (navigation, snackbar)
│   └── ...other helpers
├── internationalization/        # i18n with intl package (Spanish)
├── models/                      # Dart models
│   ├── empleado.dart
│   ├── asistencia.dart
│   ├── evaluacion.dart
│   ├── vacante.dart
│   ├── candidato.dart
│   ├── nomina.dart
│   ├── area.dart
│   └── models.dart              # Barrel file
├── pages/                       # Full-page widgets
│   ├── main_container/          # Main layout with sidebar/navbar + header
│   │   └── main_container_page.dart
│   ├── dashboard/               # Dashboard RRHH
│   │   ├── dashboard_page.dart
│   │   └── widgets/
│   │       ├── kpi_cards.dart
│   │       ├── attendance_chart.dart
│   │       ├── employee_status_chart.dart
│   │       └── alerts_widget.dart
│   ├── empleados/               # Gestión de Empleados
│   │   ├── empleados_page.dart
│   │   └── widgets/
│   │       ├── empleado_form.dart
│   │       ├── empleado_pluto_grid.dart
│   │       └── empleado_mobile_card.dart
│   ├── asistencia/              # Asistencia y Horarios
│   │   ├── asistencia_page.dart
│   │   └── widgets/
│   │       ├── attendance_calendar.dart
│   │       ├── attendance_summary.dart
│   │       └── attendance_form.dart
│   ├── evaluaciones/            # Evaluaciones de Desempeño
│   │   ├── evaluaciones_page.dart
│   │   └── widgets/
│   │       ├── evaluacion_form.dart
│   │       ├── competencias_editor.dart
│   │       └── evaluacion_card.dart
│   ├── reclutamiento/           # Reclutamiento
│   │   ├── reclutamiento_page.dart
│   │   └── widgets/
│   │       ├── vacante_card.dart
│   │       ├── candidato_list.dart
│   │       └── vacante_form.dart
│   ├── nomina/                  # Nómina y Pagos
│   │   ├── nomina_page.dart
│   │   └── widgets/
│   │       ├── payroll_summary.dart
│   │       └── period_selector.dart
│   ├── reportes/                # Reportes
│   │   ├── reportes_page.dart
│   │   └── widgets/
│   │       ├── attendance_report_chart.dart
│   │       ├── performance_report_chart.dart
│   │       └── turnover_chart.dart
│   ├── configuracion/           # Configuración
│   │   ├── configuracion_page.dart
│   │   └── widgets/
│   └── page_not_found/          # 404 fallback
│       └── page_not_found.dart
├── providers/                   # ChangeNotifier providers
│   ├── navigation_provider.dart
│   ├── theme_provider.dart
│   ├── empleado_provider.dart
│   ├── asistencia_provider.dart
│   ├── evaluacion_provider.dart
│   ├── vacante_provider.dart
│   └── nomina_provider.dart
├── router/                      # GoRouter configuration
│   └── router.dart
├── theme/                       # Theme definitions
│   └── theme.dart               # AppTheme with light/dark modes
└── widgets/                     # Global reusable UI components
    ├── sidebar/
    │   ├── sidebar.dart
    │   └── sidebar_item.dart
    ├── navbar/
    │   └── mobile_navbar.dart
    ├── header/
    │   └── page_header.dart
    ├── chatbot/
    │   └── ai_assistant_dialog.dart
    ├── kpi_card.dart
    ├── status_badge.dart
    ├── avatar_widget.dart
    └── charts/
        ├── line_chart_widget.dart
        ├── pie_chart_widget.dart
        ├── bar_chart_widget.dart
        └── donut_chart_widget.dart
```

## Critical Dependencies & Integration Points

### UI Libraries
- **pluto_grid: ^8.0.0**: Data tables for desktop with `PlutoLazyPagination` (15 rows per page)
- **syncfusion_flutter_charts: ^latest**: Professional charts for dashboard and reports (line, pie, bar, donut, area)
- **google_fonts: ^6.2.1**: Typography via Inter font (institutional, clean)
- **provider: ^6.1.1**: State management
- **go_router: ^14.6.2**: Navigation and routing
- **shared_preferences: ^2.2.2**: Theme mode persistence only
- **url_launcher: ^6.2.0**: For opening https://cbluna.com/ in same window

### Demo-Specific
- **No external services**: All third-party services removed
- **No authentication**: Direct access to all pages
- **Temporal persistence**: CRUD operations work in-memory during session
- **Responsive Design**:
  - Desktop (>768px): PlutoGrid tables, collapsible sidebar
  - Mobile (≤768px): Card layouts, hamburger navbar
- **PlutoGrid Configuration**:
  - Use `PlutoLazyPagination` with `pageSizeToMove: 15` for pagination
  - Pass `rows: []` to PlutoGrid (empty) - data loaded via `fetch` callback
  - Add `ValueKey` with `themeMode` to force rebuild on theme change
- **Date Format**: Spanish locale
  - **Full DateTime**: "3 de enero del 2026 a las 13:30"
  - **Date only**: "3 de enero del 2026"
- **Money Format**: `$ 22,780.00 USD` (explicit currency symbol and code)
- **Percentage Format**: `4.00 %` (with space before %)
- **Exit Button**: "Salir de la Demo" - Redirects to https://cbluna.com/ in same window

## Important Conventions

### Naming & Organization
- **Files**: `snake_case.dart` for files, PascalCase for classes, camelCase for variables
- **Imports**: Group as (1) dart:, (2) package:flutter, (3) package:third_party, (4) relative imports
- **Constants**: SCREAMING_SNAKE_CASE for constants

### State Updates
- **Never mutate**: Always create new instances or use `notifyListeners()` in ChangeNotifiers
- **Build context usage**: Pass context when needed for theme/localization, avoid storing globally
- **Disposal**: Remember to dispose listeners/controllers in `dispose()` methods

### Error Handling
- **No network errors**: No API calls to fail
- **UI feedback**: Use SnackBar for user messages
- **Validation**: Client-side only (email format, required fields, numeric validation)

## Build & Deployment

### Commands
```bash
# Clean & prepare
flutter clean && flutter pub get

# Windows debug/release
flutter run -d windows
flutter build windows --release

# Web deployment
flutter build web --release
# Output: build/web/

# Mobile builds
flutter build apk --release      # Android
flutter build ios --release      # iOS
```

## Pages Overview

### 1. Dashboard RRHH (`/`)
**Purpose**: Executive overview of human resources status

**KPIs**:
| KPI | Icon | Color |
|-----|------|-------|
| Total Empleados | `Icons.people` | Primary |
| Empleados Activos | `Icons.check_circle` | Success (green) |
| Asistencia Hoy | `Icons.event_available` | Success |
| Faltas del Mes | `Icons.event_busy` | Warning |
| Evaluaciones Pendientes | `Icons.star_border` | Accent (purple) |

**Charts** (Syncfusion):
- Line chart: Attendance trend over time
- Donut chart: Employees by status
- Bar chart: Attendance by department

**Widgets**:
- Alert widget: Upcoming birthdays and anniversaries
- Certifications expiring soon
- Performance reviews due

### 2. Gestión de Empleados (`/empleados`)
**Purpose**: Primary employee management - CRUD operations

**Table Columns** (PlutoGrid):
| Column | Description |
|--------|-------------|
| Foto | Avatar circular |
| Nombre completo | First name + Last name |
| Puesto | Position badge with color |
| Área | Department |
| Antigüedad | Years and months calculated |
| Estado | Status badge with icon |
| Última Evaluación | Date or "Pendiente" |
| Acciones | View/Edit/Evaluate |

**Features**:
- Create new employee
- Edit existing employee information
- Change employee status (active/vacation/leave/etc.)
- Filter by status, area, position
- Search by name
- View employee profile (modal with full details)

### 3. Asistencia y Horarios (`/asistencia`)
**Purpose**: Daily attendance tracking and schedules

**Components**:
- Calendar view with color-coded attendance
  - Green: Present/On time
  - Yellow: Late arrival
  - Red: Absence
  - Blue: Justified absence
  - Purple: Vacation/Leave
- Employee selector dropdown
- Date range filter
- Quick actions:
  - "Registrar Llegada Tarde" (simulated)
  - "Justificar Falta" (opens modal)
  - "Registrar Entrada/Salida"

**Stats Panel**:
- Punctuality percentage
- Absences this month
- Late arrivals count
- Average arrival time

### 4. Evaluaciones de Desempeño (`/evaluaciones`)
**Purpose**: Performance review management

**Components**:
- List of evaluations (cards or small table)
- Each evaluation shows:
  - Employee name with avatar
  - Evaluation date
  - Average rating (1-5 stars)
  - Status badge (Pendiente/Completada/Programada)

**Evaluation Form** (modal or page):
- Employee selector
- Competencies section:
  - Liderazgo (1-5 stars)
  - Trabajo en Equipo (1-5 stars)
  - Habilidades Técnicas (1-5 stars)
  - Comunicación (1-5 stars)
  - Resolución de Problemas (1-5 stars)
- General comments textarea
- Improvement plan section (collapsible)
- Overall average (calculated automatically)
- Evaluator name input

**Features**:
- Create new evaluation
- View historical evaluations
- Filter by employee, date, status
- Export evaluation (simulated)

### 5. Reclutamiento (`/reclutamiento`)
**Purpose**: Job postings and candidate management (simplified)

**Vacantes Section**:
- Card layout for each opening:
  - Job title
  - Department
  - Status badge (Abierta/En Proceso/Cerrada)
  - Total candidates
  - Opening date
  - Quick view button

**Candidatos Section**:
- List of candidates per vacancy:
  - Name
  - Email
  - Status badge:
    - En Revisión (gray)
    - Entrevista Agendada (blue)
    - Entrevista Completada (purple)
    - Oferta Enviada (amber)
    - Contratado (green)
    - Rechazado (red)
  - Application date
  - Actions: View details, Change status

**Features**:
- Create new job posting (simulated)
- Add candidate (simulated)
- Move candidate through stages
- Filter by status

### 6. Nómina y Pagos (`/nomina`)
**Purpose**: Payroll overview (highly summarized for sensitivity)

**Display**:
- Period selector (month/year dropdown)
- Status display:
  - ✅ Calculada
  - ⏳ Pendiente
  - 💰 Pagada
- Total employees included
- Payment date (if applicable)
- **NO individual amounts shown in demo**

**Action**:
- "Ver Resumen" button → Opens modal with:
  - General statistics
  - No personal sensitive data
  - Placeholder text about payroll process

### 7. Reportes (`/reportes`)
**Purpose**: HR analytics and insights

**Charts** (Syncfusion):
- Attendance report by area (bar chart)
- Performance evaluations distribution (line chart)
- Employee turnover rate (area chart)
- Top performers (horizontal bar with names)
- Overtime hours accumulated (table or chart)

**Filters**:
- Date range picker
- Department multiselect
- Employee selector

**Export** (simulated):
- "Exportar PDF" button (shows success message)
- "Exportar Excel" button (shows success message)

### 8. Configuración (`/configuracion`)
**Purpose**: System settings and parameters

**Settings Display**:
- ✅ **Visible/Editable** (simulated):
  - Áreas/Departamentos list
  - Puestos list
  - Horarios estándar
  - Días de vacaciones anuales
  - Competencias para evaluaciones
- 🔒 **Locked/View Only**:
  - Roles y permisos (shows lock icon)
  - Integraciones (shows "Próximamente")
  - Nómina settings (sensitive)

**Visual**:
- Settings organized in cards
- Toggle switches (visual only, no real effect)
- Lock icons on restricted sections

## PlutoGrid Design Standards

### Container & Borders
```dart
Container(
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
  child: ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: PlutoGrid(...),
  ),
)
```

### Column Auto-Sizing
```dart
configuration: PlutoGridConfiguration(
  columnSize: const PlutoGridColumnSizeConfig(
    autoSizeMode: PlutoAutoSizeMode.scale,
    resizeMode: PlutoResizeMode.normal,
  ),
)
```

### Status Badge Renderer (Employee Status)
```dart
renderer: (ctx) {
  final estado = ctx.cell.value as String;
  Color badgeColor;
  IconData icon;
  
  switch (estado.toLowerCase()) {
    case 'activo':
      badgeColor = theme.success;
      icon = Icons.check_circle;
      break;
    case 'vacaciones':
      badgeColor = theme.primary;
      icon = Icons.beach_access;
      break;
    case 'evaluacion':
      badgeColor = theme.accent;
      icon = Icons.star;
      break;
    case 'inactivo':
      badgeColor = theme.error;
      icon = Icons.cancel;
      break;
    default:
      badgeColor = theme.neutral;
      icon = Icons.help_outline;
  }
  
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: badgeColor.withOpacity(0.15),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: badgeColor, width: 1),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: badgeColor),
        const SizedBox(width: 6),
        Text(
          estado.toUpperCase(),
          style: TextStyle(
            color: badgeColor,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ],
    ),
  );
}
```

### Avatar Column Renderer
```dart
renderer: (ctx) {
  final fotoPath = ctx.cell.value as String?;
  return Center(
    child: CircleAvatar(
      radius: 18,
      backgroundImage: fotoPath != null 
          ? AssetImage('assets/images/avatares/$fotoPath') 
          : null,
      child: fotoPath == null 
          ? Icon(Icons.person, size: 20, color: theme.textSecondary) 
          : null,
      backgroundColor: theme.border,
    ),
  );
}
```

### Star Rating Renderer (Evaluations)
```dart
renderer: (ctx) {
  final rating = ctx.cell.value as double?;
  if (rating == null) return Text('Pendiente', style: TextStyle(color: theme.textDisabled));
  
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: List.generate(5, (index) {
      return Icon(
        index < rating.round() ? Icons.star : Icons.star_border,
        size: 16,
        color: theme.accent,
      );
    }),
  );
}
```

## Quick Links
- **Demo Purpose**: Showcase CBLuna's HR management capabilities
- **Business Context**: Professional company managing 50-60 employees for optimal human capital management
- **Design System**: Institutional blue/green/purple palette with humanized enterprise aesthetic
- **Key Features**: Employee management, attendance tracking, performance evaluations, recruitment, HR analytics
- **Target Audience**: HR Directors, Operations Managers, C-Level executives evaluating HR solutions
- **Main Site**: https://cbluna.com/ (exit button destination)

---

## 🚀 PLAN DE ACCIÓN POR FASES

### FASE 1: Fundamentos y Configuración Base
**Objetivo**: Establecer la estructura del proyecto y configuración inicial

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 1.1 | Actualizar `pubspec.yaml` con dependencias correctas | `pubspec.yaml` |
| 1.2 | Crear sistema de temas (Light/Dark) | `lib/theme/theme.dart` |
| 1.3 | Crear constantes y helpers | `lib/helpers/constants.dart`, `globals.dart` |
| 1.4 | Crear funciones utilitarias | `lib/functions/` (date, month_name, date_time) |
| 1.5 | Crear modelos de datos | `lib/models/` (todos los modelos de RRHH) |
| 1.6 | Crear mock data completo | `lib/data/mock_data.dart` |

### FASE 2: Providers y Estado
**Objetivo**: Implementar la gestión de estado

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 2.1 | NavigationProvider | `lib/providers/navigation_provider.dart` |
| 2.2 | ThemeProvider (con persistencia) | `lib/providers/theme_provider.dart` |
| 2.3 | EmpleadoProvider (CRUD) | `lib/providers/empleado_provider.dart` |
| 2.4 | AsistenciaProvider | `lib/providers/asistencia_provider.dart` |
| 2.5 | EvaluacionProvider | `lib/providers/evaluacion_provider.dart` |
| 2.6 | VacanteProvider | `lib/providers/vacante_provider.dart` |
| 2.7 | NominaProvider | `lib/providers/nomina_provider.dart` |

### FASE 3: Infraestructura de UI
**Objetivo**: Crear componentes globales reutilizables

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 3.1 | Router con todas las rutas | `lib/router/router.dart` |
| 3.2 | MainContainer (layout principal) | `lib/pages/main_container/` |
| 3.3 | Sidebar (desktop, colapsable) | `lib/widgets/sidebar/` |
| 3.4 | MobileNavbar (hamburger menu) | `lib/widgets/navbar/` |
| 3.5 | PageHeader (con toggle tema + chatbot) | `lib/widgets/header/` |
| 3.6 | AI Assistant Dialog (simulado) | `lib/widgets/chatbot/` |
| 3.7 | KPI Card widget | `lib/widgets/kpi_card.dart` |
| 3.8 | Status Badge widget | `lib/widgets/status_badge.dart` |
| 3.9 | Avatar widget | `lib/widgets/avatar_widget.dart` |
| 3.10 | Main.dart con MultiProvider | `lib/main.dart` |

### FASE 4: Dashboard RRHH
**Objetivo**: Página de inicio con KPIs y gráficos

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 4.1 | Dashboard page base | `lib/pages/dashboard/dashboard_page.dart` |
| 4.2 | KPI Cards section | `lib/pages/dashboard/widgets/kpi_cards.dart` |
| 4.3 | Attendance chart (Syncfusion line) | `lib/pages/dashboard/widgets/attendance_chart.dart` |
| 4.4 | Employee status chart (donut) | `lib/pages/dashboard/widgets/employee_status_chart.dart` |
| 4.5 | Alerts widget | `lib/pages/dashboard/widgets/alerts_widget.dart` |

### FASE 5: Gestión de Empleados
**Objetivo**: CRUD completo de empleados

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 5.1 | Empleados page base | `lib/pages/empleados/empleados_page.dart` |
| 5.2 | PlutoGrid table (desktop) | `lib/pages/empleados/widgets/empleado_pluto_grid.dart` |
| 5.3 | Mobile cards | `lib/pages/empleados/widgets/empleado_mobile_card.dart` |
| 5.4 | Empleado form (create/edit) | `lib/pages/empleados/widgets/empleado_form.dart` |

### FASE 6: Asistencia y Horarios
**Objetivo**: Tracking de asistencia y gestión de horarios

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 6.1 | Asistencia page base | `lib/pages/asistencia/asistencia_page.dart` |
| 6.2 | Attendance calendar | `lib/pages/asistencia/widgets/attendance_calendar.dart` |
| 6.3 | Attendance summary | `lib/pages/asistencia/widgets/attendance_summary.dart` |
| 6.4 | Attendance form | `lib/pages/asistencia/widgets/attendance_form.dart` |

### FASE 7: Evaluaciones de Desempeño
**Objetivo**: Sistema de evaluación de rendimiento

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 7.1 | Evaluaciones page base | `lib/pages/evaluaciones/evaluaciones_page.dart` |
| 7.2 | Evaluacion form | `lib/pages/evaluaciones/widgets/evaluacion_form.dart` |
| 7.3 | Competencias editor | `lib/pages/evaluaciones/widgets/competencias_editor.dart` |
| 7.4 | Evaluacion card | `lib/pages/evaluaciones/widgets/evaluacion_card.dart` |

### FASE 8: Reclutamiento
**Objetivo**: Gestión de vacantes y candidatos

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 8.1 | Reclutamiento page base | `lib/pages/reclutamiento/reclutamiento_page.dart` |
| 8.2 | Vacante card | `lib/pages/reclutamiento/widgets/vacante_card.dart` |
| 8.3 | Candidato list | `lib/pages/reclutamiento/widgets/candidato_list.dart` |
| 8.4 | Vacante form | `lib/pages/reclutamiento/widgets/vacante_form.dart` |

### FASE 9: Nómina y Pagos
**Objetivo**: Vista resumida de nómina (sensible)

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 9.1 | Nomina page base | `lib/pages/nomina/nomina_page.dart` |
| 9.2 | Payroll summary | `lib/pages/nomina/widgets/payroll_summary.dart` |
| 9.3 | Period selector | `lib/pages/nomina/widgets/period_selector.dart` |

### FASE 10: Reportes
**Objetivo**: Analytics y reportes de RRHH

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 10.1 | Reportes page base | `lib/pages/reportes/reportes_page.dart` |
| 10.2 | Attendance report chart | `lib/pages/reportes/widgets/attendance_report_chart.dart` |
| 10.3 | Performance report chart | `lib/pages/reportes/widgets/performance_report_chart.dart` |
| 10.4 | Turnover chart | `lib/pages/reportes/widgets/turnover_chart.dart` |

### FASE 11: Configuración
**Objetivo**: Parámetros del sistema RRHH

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 11.1 | Configuración page | `lib/pages/configuracion/configuracion_page.dart` |

### FASE 12: Pulido Final
**Objetivo**: Refinamiento y testing

| Paso | Descripción |
|------|-------------|
| 12.1 | Page Not Found (404) |
| 12.2 | Responsive testing (desktop/mobile) |
| 12.3 | Theme toggle testing (light/dark) |
| 12.4 | CRUD operations testing |
| 12.5 | Build web y Chrome |

---

## Resumen de Fases

| Fase | Nombre | Archivos Aprox. | Prioridad |
|------|--------|-----------------|-----------|
| 1 | Fundamentos | 10-12 | 🔴 Crítica |
| 2 | Providers | 7 | 🔴 Crítica |
| 3 | UI Infrastructure | 10-12 | 🔴 Crítica |
| 4 | Dashboard RRHH | 5 | 🟠 Alta |
| 5 | Empleados | 4 | 🟠 Alta |
| 6 | Asistencia | 4 | 🟠 Alta |
| 7 | Evaluaciones | 4 | 🟡 Media |
| 8 | Reclutamiento | 4 | 🟡 Media |
| 9 | Nómina | 3 | 🟡 Media |
| 10 | Reportes | 4 | 🟡 Media |
| 11 | Configuración | 1 | 🟢 Baja |
| 12 | Pulido | - | 🟢 Baja |

**Total estimado**: ~60-65 archivos nuevos/modificados
