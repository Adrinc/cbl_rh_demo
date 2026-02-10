import 'package:flutter/material.dart';
import '../theme/theme.dart';

/// Widget de avatar circular para mostrar foto de empleado
/// Si no hay foto, muestra un icono de persona con iniciales opcionales
class AvatarWidget extends StatelessWidget {
  final String? fotoPath;
  final String? nombre;
  final double radius;
  final Color? backgroundColor;
  final VoidCallback? onTap;

  const AvatarWidget({
    super.key,
    this.fotoPath,
    this.nombre,
    this.radius = 20,
    this.backgroundColor,
    this.onTap,
  });

  /// Obtiene las iniciales del nombre (primeras letras de cada palabra)
  String _getIniciales() {
    if (nombre == null || nombre!.isEmpty) return '?';

    final palabras = nombre!.trim().split(' ');
    if (palabras.isEmpty) return '?';

    if (palabras.length == 1) {
      return palabras[0].substring(0, 1).toUpperCase();
    }

    return palabras[0].substring(0, 1).toUpperCase() +
        palabras[palabras.length - 1].substring(0, 1).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final bgColor = backgroundColor ?? theme.border;

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: _buildAvatar(theme, bgColor),
      );
    }

    return _buildAvatar(theme, bgColor);
  }

  Widget _buildAvatar(AppTheme theme, Color bgColor) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: bgColor,
      backgroundImage: fotoPath != null && fotoPath!.isNotEmpty
          ? AssetImage('assets/images/avatares/$fotoPath')
          : null,
      child: fotoPath == null || fotoPath!.isEmpty
          ? (nombre != null && nombre!.isNotEmpty
              ? Text(
                  _getIniciales(),
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontSize: radius * 0.5,
                    fontWeight: FontWeight.w600,
                  ),
                )
              : Icon(
                  Icons.person,
                  size: radius,
                  color: theme.textSecondary,
                ))
          : null,
    );
  }
}
