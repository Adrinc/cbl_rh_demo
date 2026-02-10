import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_strategy/url_strategy.dart';

// Providers
import 'providers/navigation_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/empleado_provider.dart';
import 'providers/asistencia_provider.dart';
import 'providers/evaluacion_provider.dart';
import 'providers/vacante_provider.dart';
import 'providers/nomina_provider.dart';

// Router
import 'router/router.dart';

// Theme
import 'theme/theme.dart';

// Helpers
import 'helpers/constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Remover el # de las URLs en web
  setPathUrlStrategy();

  // Inicializar ThemeProvider para cargar tema guardado
  final themeProvider = ThemeProvider();
  await themeProvider.loadThemeMode();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => EmpleadoProvider()),
        ChangeNotifierProvider(create: (_) => AsistenciaProvider()),
        ChangeNotifierProvider(create: (_) => EvaluacionProvider()),
        ChangeNotifierProvider(create: (_) => VacanteProvider()),
        ChangeNotifierProvider(create: (_) => NominaProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp.router(
      title: companyTagline,
      debugShowCheckedModeBanner: false,
      // Router configuration
      routerConfig: appRouter,
      // Theme configuration
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        extensions: <ThemeExtension<dynamic>>[
          AppTheme.light(),
        ],
        // Tipografía
        textTheme: GoogleFonts.interTextTheme(),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        extensions: <ThemeExtension<dynamic>>[
          AppTheme.dark(),
        ],
        // Tipografía
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      ),
      themeMode: themeProvider.themeMode,
      // Locale
      locale: const Locale('es', 'MX'),
      supportedLocales: const [
        Locale('es', 'MX'),
        Locale('es', 'ES'),
      ],
    );
  }
}
