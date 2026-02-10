import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pluto_grid/pluto_grid.dart';
import '../theme/theme.dart';

final GlobalKey<ScaffoldMessengerState> snackbarKey =
    GlobalKey<ScaffoldMessengerState>();

late final SharedPreferences prefs;

Future<void> initGlobals() async {
  prefs = await SharedPreferences.getInstance();
}

PlutoGridScrollbarConfig plutoGridScrollbarConfig(BuildContext context) {
  final theme = Theme.of(context).extension<AppTheme>()!;
  return PlutoGridScrollbarConfig(
    isAlwaysShown: true,
    scrollbarThickness: 5,
    hoverWidth: 20,
    scrollBarColor: theme.primary,
  );
}

PlutoGridStyleConfig plutoGridStyleConfig(BuildContext context,
    {double rowHeight = 50}) {
  final theme = Theme.of(context).extension<AppTheme>()!;
  return PlutoGridStyleConfig(
    menuBackgroundColor: theme.surface,
    gridPopupBorderRadius: BorderRadius.circular(12),
    enableColumnBorderVertical: false,
    enableColumnBorderHorizontal: false,
    enableCellBorderVertical: false,
    enableCellBorderHorizontal: true,
    columnTextStyle: TextStyle(
      color: theme.textPrimary,
      fontWeight: FontWeight.w600,
      fontSize: 12,
    ),
    cellTextStyle: TextStyle(
      color: theme.textPrimary,
      fontSize: 12,
    ),
    iconColor: theme.primary,
    rowColor: Colors.transparent,
    borderColor: theme.border,
    rowHeight: rowHeight,
    checkedColor: theme.primary,
    enableRowColorAnimation: true,
    gridBackgroundColor: Colors.transparent,
    gridBorderColor: Colors.transparent,
    activatedColor: theme.background,
    activatedBorderColor: theme.primary,
  );
}

PlutoGridStyleConfig plutoGridBigStyleConfig(BuildContext context) {
  final theme = Theme.of(context).extension<AppTheme>()!;
  return PlutoGridStyleConfig(
    menuBackgroundColor: theme.surface,
    gridPopupBorderRadius: BorderRadius.circular(12),
    enableColumnBorderVertical: false,
    enableColumnBorderHorizontal: false,
    enableCellBorderVertical: false,
    enableCellBorderHorizontal: true,
    columnTextStyle: TextStyle(
      color: theme.textSecondary,
      fontWeight: FontWeight.w600,
      fontSize: 12,
    ),
    cellTextStyle: TextStyle(
      color: theme.textPrimary,
      fontSize: 12,
    ),
    iconColor: theme.primary,
    rowColor: Colors.transparent,
    borderColor: Colors.transparent,
    rowHeight: 50,
    columnHeight: 100,
    checkedColor: theme.primary,
    enableRowColorAnimation: true,
    gridBackgroundColor: Colors.transparent,
    gridBorderColor: Colors.transparent,
    activatedColor: theme.background,
    activatedBorderColor: theme.primary,
    gridBorderRadius: BorderRadius.circular(12),
  );
}

PlutoGridStyleConfig plutoGridDashboardStyleConfig(BuildContext context) {
  final theme = Theme.of(context).extension<AppTheme>()!;
  return PlutoGridStyleConfig(
    menuBackgroundColor: theme.surface,
    gridPopupBorderRadius: BorderRadius.circular(12),
    enableColumnBorderVertical: false,
    enableColumnBorderHorizontal: false,
    enableCellBorderVertical: false,
    enableCellBorderHorizontal: true,
    columnTextStyle: TextStyle(
      color: theme.textSecondary,
      fontWeight: FontWeight.w600,
      fontSize: 12,
    ),
    cellTextStyle: TextStyle(
      color: theme.textPrimary,
      fontSize: 12,
    ),
    iconColor: theme.primary,
    rowColor: Colors.transparent,
    borderColor: theme.border,
    rowHeight: 50,
    checkedColor: theme.primary,
    enableRowColorAnimation: true,
    gridBackgroundColor: Colors.transparent,
    gridBorderColor: Colors.transparent,
    activatedColor: theme.background,
    activatedBorderColor: theme.primary,
  );
}

PlutoGridStyleConfig plutoGridPopUpStyleConfig(BuildContext context) {
  final theme = Theme.of(context).extension<AppTheme>()!;
  return PlutoGridStyleConfig(
    menuBackgroundColor: theme.background,
    gridPopupBorderRadius: BorderRadius.circular(12),
    enableColumnBorderVertical: false,
    columnTextStyle: TextStyle(
      color: theme.textPrimary,
      fontSize: 12,
    ),
    iconColor: theme.primary,
    borderColor: Colors.transparent,
    rowHeight: 40,
    rowColor: Colors.transparent,
    cellTextStyle: TextStyle(
      color: theme.textPrimary,
      fontSize: 12,
    ),
    enableColumnBorderHorizontal: false,
    enableCellBorderVertical: false,
    enableCellBorderHorizontal: false,
    checkedColor: Colors.transparent,
    enableRowColorAnimation: false,
    gridBackgroundColor: Colors.transparent,
    gridBorderColor: Colors.transparent,
    activatedColor: theme.background,
    activatedBorderColor: theme.primary,
  );
}

PlutoGridStyleConfig plutoGridStyleConfigContentManager(BuildContext context,
    {double rowHeight = 50}) {
  final theme = Theme.of(context).extension<AppTheme>()!;
  return PlutoGridStyleConfig(
    menuBackgroundColor: theme.surface,
    gridPopupBorderRadius: BorderRadius.circular(12),
    enableColumnBorderVertical: true,
    enableColumnBorderHorizontal: true,
    enableCellBorderVertical: true,
    enableCellBorderHorizontal: true,
    columnHeight: 100,
    columnTextStyle: TextStyle(
      color: theme.textPrimary,
      fontWeight: FontWeight.w600,
      fontSize: 12,
    ),
    cellTextStyle: TextStyle(
      color: theme.textPrimary,
      fontSize: 12,
    ),
    iconColor: theme.primary,
    rowColor: Colors.transparent,
    borderColor: theme.border,
    rowHeight: rowHeight,
    checkedColor: theme.primary,
    enableRowColorAnimation: true,
    gridBackgroundColor: Colors.transparent,
    gridBorderColor: Colors.transparent,
    activatedColor: theme.background,
    activatedBorderColor: theme.primary,
    gridBorderRadius: BorderRadius.circular(12),
  );
}
