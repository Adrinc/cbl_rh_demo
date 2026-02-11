import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../theme/theme.dart';
import '../chatbot/ai_assistant_dialog.dart';

/// Header global de la aplicación con breadcrumb, búsqueda, tema y chatbot
class PageHeader extends StatelessWidget {
  final String titulo;
  final String? subtitulo;
  final List<String>? breadcrumbs;
  final Widget? accionExtra;

  const PageHeader({
    super.key,
    required this.titulo,
    this.subtitulo,
    this.breadcrumbs,
    this.accionExtra,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final isMobile = MediaQuery.of(context).size.width <= 768;
    final themeProvider = context.watch<ThemeProvider>();

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 24,
        vertical: isMobile ? 12 : 16,
      ),
      decoration: BoxDecoration(
        color: theme.surface,
        border: Border(
          bottom: BorderSide(color: theme.border, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: theme.textPrimary.withOpacity(0.03),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Layout adaptativo: Desktop = Row, Mobile = Column
          if (isMobile) ...[
            // MOBILE: Título primero, botones abajo
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Título y subtítulo
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      titulo,
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: theme.textPrimary,
                        height: 1.2,
                      ),
                    ),
                    if (subtitulo != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        subtitulo!,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: theme.textSecondary,
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 10),
                // Botones de acción en segunda fila
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // Acción extra (opcional)
                    if (accionExtra != null) ...[
                      accionExtra!,
                      const SizedBox(width: 8),
                    ],
                    // Botón AI Assistant
                    _buildAIButton(context, theme, isMobile),
                    const SizedBox(width: 8),
                    // Botón toggle tema
                    _buildThemeToggle(context, theme, themeProvider),
                  ],
                ),
              ],
            ),
          ] else ...[
            // DESKTOP: Row horizontal tradicional
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Breadcrumbs (solo en desktop)
                      if (breadcrumbs != null && breadcrumbs!.isNotEmpty)
                        _buildBreadcrumbs(theme),
                      // Título
                      Text(
                        titulo,
                        style: GoogleFonts.inter(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: theme.textPrimary,
                        ),
                      ),
                      // Subtítulo
                      if (subtitulo != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          subtitulo!,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: theme.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                // Acciones
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Acción extra (opcional)
                    if (accionExtra != null) ...[
                      accionExtra!,
                      const SizedBox(width: 8),
                    ],
                    // Botón AI Assistant con animación sutil
                    _buildAIButton(context, theme, isMobile),
                    const SizedBox(width: 8),
                    // Botón toggle tema
                    _buildThemeToggle(context, theme, themeProvider),
                  ],
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBreadcrumbs(AppTheme theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          for (int i = 0; i < breadcrumbs!.length; i++) ...[
            Text(
              breadcrumbs![i],
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: i == breadcrumbs!.length - 1
                    ? theme.primary
                    : theme.textSecondary,
              ),
            ),
            if (i < breadcrumbs!.length - 1) ...[
              const SizedBox(width: 6),
              Icon(
                Icons.chevron_right,
                size: 16,
                color: theme.textDisabled,
              ),
              const SizedBox(width: 6),
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildAIButton(BuildContext context, AppTheme theme, bool isMobile) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 2000),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        final pulseScale = 1.0 + (0.05 * value);
        return Transform.scale(
          scale: pulseScale,
          child: Tooltip(
            message: 'Asistente IA de RRHH',
            child: IconButton(
              icon: Icon(
                Icons.psychology_outlined,
                color: theme.accent,
                size: isMobile ? 22 : 24,
              ),
              onPressed: () => AIAssistantDialog.show(context),
              style: IconButton.styleFrom(
                backgroundColor: theme.accent.withOpacity(0.1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        );
      },
      onEnd: () {
        // Reiniciar la animación continuamente
        // (nota: en producción se haría con AnimationController)
      },
    );
  }

  Widget _buildThemeToggle(
    BuildContext context,
    AppTheme theme,
    ThemeProvider themeProvider,
  ) {
    final isDark = themeProvider.themeMode == ThemeMode.dark;
    final isMobile = MediaQuery.of(context).size.width <= 768;

    return Tooltip(
      message: isDark ? 'Modo claro' : 'Modo oscuro',
      child: IconButton(
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) {
            return RotationTransition(
              turns: animation,
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          child: Icon(
            isDark ? Icons.light_mode : Icons.dark_mode,
            key: ValueKey(isDark),
            color: theme.textPrimary,
            size: isMobile ? 22 : 24,
          ),
        ),
        onPressed: () => themeProvider.toggleTheme(),
        style: IconButton.styleFrom(
          backgroundColor: theme.border.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}
