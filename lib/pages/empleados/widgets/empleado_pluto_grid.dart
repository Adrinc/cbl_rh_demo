import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:pluto_grid/pluto_grid.dart';
import '../../../models/models.dart';
import '../../../providers/empleado_provider.dart';
import '../../../theme/theme.dart';
import '../../../widgets/status_badge.dart';
import '../../../widgets/avatar_widget.dart';
import 'empleado_form.dart';

/// Tabla PlutoGrid para visualizar y gestionar empleados (desktop)
class EmpleadoPlutoGrid extends StatefulWidget {
  final VoidCallback? onRefresh;

  const EmpleadoPlutoGrid({
    super.key,
    this.onRefresh,
  });

  @override
  State<EmpleadoPlutoGrid> createState() => _EmpleadoPlutoGridState();
}

class _EmpleadoPlutoGridState extends State<EmpleadoPlutoGrid> {
  late PlutoGridStateManager stateManager;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final themeMode = Theme.of(context).brightness;
    final empleadoProvider = context.watch<EmpleadoProvider>();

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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: PlutoGrid(
          key: ValueKey(themeMode),
          columns: _buildColumns(theme, empleadoProvider),
          rows: empleadoProvider.empleadosRows,
          onLoaded: (PlutoGridOnLoadedEvent event) {
            stateManager = event.stateManager;
          },
          configuration: PlutoGridConfiguration(
            columnSize: const PlutoGridColumnSizeConfig(
              autoSizeMode: PlutoAutoSizeMode.scale,
              resizeMode: PlutoResizeMode.normal,
            ),
            style: PlutoGridStyleConfig(
              gridBackgroundColor: theme.surface,
              rowColor: theme.surface,
              oddRowColor: theme.background.withOpacity(0.5),
              activatedColor: theme.primary.withOpacity(0.08),
              gridBorderColor: theme.border,
              borderColor: theme.border,
              activatedBorderColor: theme.primary,
              inactivatedBorderColor: theme.border,
              iconColor: theme.textPrimary,
              disabledIconColor: theme.textSecondary,
              menuBackgroundColor: theme.surface,
              cellTextStyle: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: theme.textPrimary,
              ),
              columnTextStyle: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: theme.textPrimary,
              ),
              cellColorInEditState: theme.background,
              cellColorInReadOnlyState: theme.surface,
              columnHeight: 50,
              rowHeight: 70,
              defaultColumnTitlePadding: const EdgeInsets.all(12),
              defaultCellPadding: const EdgeInsets.all(8),
            ),
            localeText: const PlutoGridLocaleText.spanish(),
            scrollbar: PlutoGridScrollbarConfig(
              scrollbarThickness: 8,
              scrollbarThicknessWhileDragging: 10,
            ),
          ),
          createFooter: (stateManager) {
            stateManager.setPageSize(
              15,
              notify: false,
            );
            return PlutoPagination(stateManager);
          },
        ),
      ),
    );
  }

  List<PlutoColumn> _buildColumns(
      AppTheme theme, EmpleadoProvider empleadoProvider) {
    return [
      PlutoColumn(
        title: 'Foto',
        field: 'foto',
        type: PlutoColumnType.text(),
        width: 70,
        enableRowChecked: false,
        renderer: (ctx) {
          final empleado = ctx.row.cells['_objeto']!.value as Empleado;
          return Center(
            child: AvatarWidget(
              fotoPath: empleado.foto,
              nombre: empleado.nombreCompleto,
              radius: 35,
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Nombre Completo',
        field: 'nombre',
        type: PlutoColumnType.text(),
        width: 180,
      ),
      PlutoColumn(
        title: 'Puesto',
        field: 'puesto',
        type: PlutoColumnType.text(),
        width: 150,
      ),
      PlutoColumn(
        title: 'Área',
        field: 'area',
        type: PlutoColumnType.text(),
        width: 140,
      ),
      PlutoColumn(
        title: 'Antigüedad',
        field: 'antiguedad',
        type: PlutoColumnType.text(),
        width: 100,
        renderer: (ctx) {
          final empleado = ctx.row.cells['_objeto']!.value as Empleado;
          final anios =
              DateTime.now().difference(empleado.fechaIngreso).inDays ~/ 365;
          return Center(
            child: Text(
              '$anios años',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: theme.textPrimary,
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Estado',
        field: 'estado',
        type: PlutoColumnType.text(),
        width: 130,
        renderer: (ctx) {
          final empleado = ctx.row.cells['_objeto']!.value as Empleado;
          return Center(
            child: StatusBadge.empleado(empleado.estado),
          );
        },
      ),
      PlutoColumn(
        title: 'Última Evaluación',
        field: 'evaluacion',
        type: PlutoColumnType.text(),
        width: 140,
      ),
      PlutoColumn(
        title: 'Acciones',
        field: 'acciones',
        type: PlutoColumnType.text(),
        width: 150,
        enableColumnDrag: false,
        renderer: (ctx) {
          final empleado = ctx.row.cells['_objeto']!.value as Empleado;
          return Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.visibility, size: 18, color: theme.primary),
                  tooltip: 'Ver detalles',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Ver ${empleado.nombreCompleto}')),
                    );
                  },
                ),
                IconButton(
                  icon: Icon(Icons.edit, size: 18, color: theme.accent),
                  tooltip: 'Editar',
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => EmpleadoForm(
                        empleado: empleado,
                        onSuccess: widget.onRefresh,
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: Icon(Icons.delete, size: 18, color: theme.error),
                  tooltip: 'Eliminar',
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (dialogContext) => AlertDialog(
                        title: const Text('Eliminar empleado'),
                        content: Text(
                            '¿Estás seguro de que deseas eliminar a ${empleado.nombre}?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(dialogContext),
                            child: const Text('Cancelar'),
                          ),
                          TextButton(
                            onPressed: () async {
                              await empleadoProvider
                                  .eliminarEmpleado(empleado.id);
                              if (dialogContext.mounted) {
                                Navigator.pop(dialogContext);
                                widget.onRefresh?.call();
                              }
                            },
                            child: Text(
                              'Eliminar',
                              style: TextStyle(color: theme.error),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
      // Columna oculta para objeto completo
      PlutoColumn(
        title: '_objeto',
        field: '_objeto',
        type: PlutoColumnType.text(),
        hide: true,
      ),
    ];
  }
}
