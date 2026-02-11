import 'package:flutter/material.dart';
import '../../widgets/sidebar/sidebar.dart';
import '../../widgets/navbar/mobile_navbar.dart';
import '../../theme/theme.dart';
import '../../helpers/constants.dart';

/// Layout principal que envuelve todas las páginas
/// Responsivo: desktop muestra Sidebar, mobile muestra Drawer
class MainContainerPage extends StatelessWidget {
  final Widget child;

  const MainContainerPage({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width <= mobileSize;

    return Scaffold(
      backgroundColor: theme.background,
      // AppBar solo en mobile con botón hamburguesa
      appBar: isMobile
          ? AppBar(
              backgroundColor: theme.surface,
              elevation: 0,
              iconTheme: IconThemeData(color: theme.textPrimary),
              title: Text(
                'RRHH Portal',
                style: TextStyle(
                  color: theme.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              centerTitle: false,
            )
          : null,
      // Drawer solo en mobile
      drawer: isMobile ? const MobileNavbar() : null,
      body: Row(
        children: [
          // Sidebar solo en desktop
          if (!isMobile) const Sidebar(),
          // Contenido principal
          Expanded(
            child: child,
          ),
        ],
      ),
    );
  }
}
