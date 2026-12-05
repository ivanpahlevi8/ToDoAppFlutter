import 'package:flutter/material.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';

/// Themed yes/no dialog for actions that can't be undone (delete, leave...).
///
/// Returns true only when the user taps the confirm button; Cancel or
/// tapping outside returns false.
///
/// ```dart
/// final ok = await showConfirmDialog(
///   context,
///   title: "Delete team?",
///   message: "This can't be undone.",
///   confirmLabel: "Delete",
/// );
/// if (ok) deleteTeam();
/// ```
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  String cancelLabel = "Cancel",
}) async {
  final customColor = Theme.of(context).extension<AppCustomColors>()!;

  final bool? result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: customColor.dashboardCardColor!,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: customColor.dashboardStrongBorderColor!),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: customColor.dashboardTextPrimary!,
        ),
      ),
      content: Text(
        message,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: customColor.dashboardTextSecondary!,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          style: TextButton.styleFrom(
            foregroundColor: customColor.dashboardTextPrimary,
            textStyle:
                const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          child: Text(cancelLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          style: FilledButton.styleFrom(
            backgroundColor: customColor.errorColor!,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle:
                const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );

  // null = dismissed by tapping outside
  return result ?? false;
}
