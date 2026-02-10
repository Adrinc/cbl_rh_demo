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
  final List<Empleado> empleados;

  const EmpleadoPlutoGrid({
    super.key,
    this.onRefresh,
    required this.empleados,
  });

  @override
  State<EmpleadoPlutoGrid> createState() => _EmpleadoPlutoGridState();
}

class _EmpleadoPlutoGridState extends State<EmpleadoPlutoGrid> {
  late PlutoGridStateManager stateManager;
  final ScrollController horizontalScroll = ScrollController();

  @override
  void dispose() {
    horizontalScroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final empleadoProvider = context.read<EmpleadoProvider>();

    // Convertir a rows para PlutoGrid
    final rows = widget.empleados.map((emp) {
      return PlutoRow(
        cells: {
          'id': PlutoCell(value: emp.id),
          'foto': PlutoCell(value: emp.foto ?? ''),
          'nombre': PlutoCell(value: '${emp.nombre} ${emp.apellido}'),
          'puesto': PlutoCell(value: emp.puesto),
          'area': PlutoCell(value: emp.area),
          'antigüedad': PlutoCell(
            value:
                '${DateTime.now().difference(emp.fechaIngreso).inDays ~/ 365} años',
          ),
          'estado': PlutoCell(value: emp.estado),
          'evaluacion': PlutoCell(
            value:
                emp.ultimaEvaluacion?.toString().split(' ')[0] ?? 'Pendiente',
          ),
          'acciones': PlutoCell(value: emp.id),
        },
      );
    }).toList();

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
          columns: [
            PlutoColumn(
              title: 'Foto',
              field: 'foto',
              type: PlutoColumnType.text(),
              width: 70,
              frozen: PlutoColumnFrozen.start,
              enableRowChecked: false,
              renderer: (rendererContext) {
                final fotoPath = rendererContext.cell.value as String;
                final nombre = rendererContext.row.cells['nombre']?.value ?? '';
                return Center(
                  child: AvatarWidget(
                    fotoPath: fotoPath.isNotEmpty ? fotoPath : null,
                    nombre: nombre,
                    radius: 18,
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
              field: 'antigüedad',
              type: PlutoColumnType.text(),
              width: 100,
            ),
            PlutoColumn(
              title: 'Estado',
              field: 'estado',
              type: PlutoColumnType.text(),
              width: 130,
              renderer: (rendererContext) {
                final estado = rendererContext.cell.value as String;
                return Center(
                  child: StatusBadge.empleado(estado),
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
              frozen: PlutoColumnFrozen.end,
              enableColumnDrag: false,
              renderer: (rendererContext) {
                final empleadoId = rendererContext.cell.value as String;
                final empleado =
                    widget.empleados.firstWhere((e) => e.id == empleadoId);

                return Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Tooltip(
                        message: 'Ver detalles',
                        child: IconButton(
                          icon: Icon(Icons.visibility,
                              size: 18, color: theme.primary),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    'Ver ${empleado.nombre} ${empleado.apellido}'),
                              ),
                            );
                          },
                        ),
                      ),
                      Tooltip(
                        message: 'Editar',
                        child: IconButton(
                          icon: Icon(Icons.edit, size: 18, color: theme.accent),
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
                      ),
                      Tooltip(
                        message: 'Eliminar',
                        child: IconButton(
                          icon:
                              Icon(Icons.delete, size: 18, color: theme.error),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Eliminar empleado'),
                                content: Text(
                                    '¿Estás seguro de que deseas eliminar a ${empleado.nombre}?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('Cancelar'),
                                  ),
                                  TextButton(
                                    onPressed: () async {
                                      await empleadoProvider
                                          .eliminarEmpleado(empleado.id);
                                      if (context.mounted) {
                                        Navigator.pop(context);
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
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
          rows: rows,
          onLoaded: (PlutoGridOnLoadedEvent event) {
            stateManager = event.stateManager;
          },
          configuration: PlutoGridConfiguration(
            columnSize: const PlutoGridColumnSizeConfig(
              autoSizeMode: PlutoAutoSizeMode.scale,
              resizeMode: PlutoResizeMode.normal,
            ),
            style: PlutoGridStyleConfig(
              cellTextStyle: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
              columnTextStyle: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
              gridBackgroundColor: theme.surface,
              gridBorderColor: theme.border,
              borderColor: theme.border,
              activatedBorderColor: theme.primary,
              activatedColor: theme.primary.withOpacity(0.1),
              rowHeight: 60,
            ),
            scrollbar: PlutoGridScrollbarConfig(
              scrollbarThickness: 8,
              scrollbarThicknessWhileDragging: 10,
            ),
          ),
          createFooter: (stateManager) {
            return PlutoLazyPagination(
              stateManager: stateManager,
              pageSizeToMove: 15,
              fetch: (PlutoLazyPaginationRequest request) async {
                // Simulado - en real sería una llamada API
                await Future.delayed(const Duration(milliseconds: 200));

                // Calcular índices para paginación
                final int startIndex = request.page * 15;
                final int endIndex = (startIndex + 15).clamp(0, rows.length);
                final paginatedRows = rows.sublist(
                  startIndex.clamp(0, rows.length),
                  endIndex,
                );

                return Future.value(PlutoLazyPaginationResponse(
                  totalPage: (rows.length / 15).ceil(),
                  rows: paginatedRows,
                ));
              },
            );
          },
        ),
      ),
    );
  }
}
