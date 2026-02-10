import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../helpers/constants.dart';
import '../pages/main_container/main_container_page.dart';
import '../pages/dashboard/dashboard_page.dart';
import '../pages/empleados/empleados_page.dart';
import '../pages/asistencia/asistencia_page.dart';
import '../pages/evaluaciones/evaluaciones_page.dart';
import '../pages/reclutamiento/reclutamiento_page.dart';
import '../pages/nomina/nomina_page.dart';
import '../pages/reportes/reportes_page.dart';
import '../pages/configuracion/configuracion_page.dart';
import '../pages/page_not_found.dart';

/// Configuración del router usando GoRouter
/// Sin animaciones de transición para cambios instantáneos entre páginas
final GoRouter appRouter = GoRouter(
  initialLocation: Routes.dashboard,
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return MainContainerPage(child: child);
      },
      routes: [
        GoRoute(
          path: Routes.dashboard,
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const DashboardPage(),
          ),
        ),
        GoRoute(
          path: Routes.empleados,
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const EmpleadosPage(),
          ),
        ),
        GoRoute(
          path: Routes.asistencia,
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const AsistenciaPage(),
          ),
        ),
        GoRoute(
          path: Routes.evaluaciones,
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const EvaluacionesPage(),
          ),
        ),
        GoRoute(
          path: Routes.reclutamiento,
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const ReclutamientoPage(),
          ),
        ),
        GoRoute(
          path: Routes.nomina,
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const NominaPage(),
          ),
        ),
        GoRoute(
          path: Routes.reportes,
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const ReportesPage(),
          ),
        ),
        GoRoute(
          path: Routes.configuracion,
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const ConfiguracionPage(),
          ),
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => const PageNotFoundPage(),
);
