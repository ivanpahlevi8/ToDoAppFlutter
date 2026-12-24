import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do_app_flutter/core/services/service_locator.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/create_todo_provider.dart';

class CreateToDoDialog extends ConsumerStatefulWidget {
  final int projectId;
  const CreateToDoDialog({super.key, required this.projectId});

  @override
  ConsumerState<CreateToDoDialog> createState() => _CreateToDoDialogState();
}

class _CreateToDoDialogState extends ConsumerState<CreateToDoDialog> {
  // inputs live in State (not in build) so typed text survives rebuilds
  final TextEditingController toDoName = TextEditingController();
  final TextEditingController toDoDescription = TextEditingController();

  bool _nameTouched = false;

  String? get _nameError {
    if (!_nameTouched) return null;
    if (toDoName.text.trim().isEmpty) return "Give your to-do a name";
    return null;
  }

  bool _descriptionTouched = false;

  String? get _descriptionError {
    if (!_descriptionTouched) return null;
    if (toDoDescription.text.trim().isEmpty) {
      return "Give your to-do a description";
    }
    return null;
  }

  // both fields are required, so the button is active only when both have text
  bool get _canSubmit =>
      toDoName.text.trim().isNotEmpty && toDoDescription.text.trim().isNotEmpty;

  void _submit() {
    // logged-in user id, saved in shared preferences at login
    final String loginUserId =
        sl<SharedPreferences>().getString("user_id") ?? "";

    // create project todo
    ref.read(createToDoProviderProvider.notifier).createToDo(
          toDoEntity: ToDoEntity(
            toDoId: 0, // assigned by the backend
            projectId: widget.projectId,
            todoName: toDoName.text.trim(),
            toDoDescription: toDoDescription.text.trim(),
            toDoState: "CREATED_TO_DO",
            toDoCreatedAt: DateTime.now().toUtc().toIso8601String(),
            toDoCreatedById: loginUserId,
          ),
        );

    context.pop();
  }

  @override
  void dispose() {
    toDoName.dispose();
    toDoDescription.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: width),
        );

    InputDecoration decoration({
      required String hint,
      required String? errorText,
    }) {
      return InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
            color: customColor.dashboardTextSecondary!.withValues(alpha: 0.75)),
        filled: true,
        fillColor: customColor.dashboardBackgroundColor,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
        helperText: "",
        helperStyle:
            TextStyle(fontSize: 12, color: customColor.dashboardTextSecondary),
        errorText: errorText, // null = no error shown
        errorStyle: TextStyle(fontSize: 12, color: customColor.errorColor!),
        counterStyle:
            TextStyle(fontSize: 12, color: customColor.dashboardTextSecondary),
        enabledBorder: border(customColor.dashboardStrongBorderColor!, 1),
        focusedBorder: border(customColor.dashboardAccent!, 2),
        errorBorder: border(customColor.errorColor!, 2),
        focusedErrorBorder: border(customColor.errorColor!, 2),
      );
    }

    final TextStyle labelStyle = TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w800,
      color: customColor.dashboardTextPrimary!,
    );

    final TextStyle inputStyle = TextStyle(
      fontSize: 16,
      height: 1.4,
      color: customColor.dashboardTextPrimary,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "New to-do",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: customColor.dashboardTextPrimary!,
                ),
              ),
              IconButton(
                onPressed: () => context.pop(),
                icon: Icon(
                  LucideIcons.x,
                  color: customColor.dashboardTextSecondary!,
                  size: 20,
                ),
              ),
            ],
          ),
          Text(
            "It will be added to the Created column",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: customColor.dashboardTextSecondary!,
            ),
          ),
          const SizedBox(height: 16),

          // to-do name
          Text("To-do name", style: labelStyle),
          const SizedBox(height: 4),
          TextField(
            controller: toDoName,
            onChanged: (_) => setState(() => _nameTouched = true),
            maxLength: 60,
            maxLengthEnforcement: MaxLengthEnforcement.enforced,
            maxLines: 1,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.sentences,
            cursorColor: customColor.dashboardAccent,
            style: inputStyle,
            decoration: decoration(
              hint: "e.g. Design login screen",
              errorText: _nameError,
            ),
          ),
          const SizedBox(height: 10),

          // to-do description
          Text("Description", style: labelStyle),
          const SizedBox(height: 4),
          TextField(
            controller: toDoDescription,
            onChanged: (_) => setState(() => _descriptionTouched = true),
            maxLength: 200,
            maxLengthEnforcement: MaxLengthEnforcement.enforced,
            minLines: 4,
            maxLines: 4,
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            textCapitalization: TextCapitalization.sentences,
            cursorColor: customColor.dashboardAccent,
            style: inputStyle,
            decoration: decoration(
              hint: "What needs to be done?",
              errorText: _descriptionError,
            ),
          ),
          const SizedBox(height: 8),

          // buttons
          Row(
            children: [
              // cancel: outlined, same dark "well" color as the fields
              Expanded(
                child: TextButton(
                  style: TextButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    backgroundColor: customColor.dashboardBackgroundColor,
                    foregroundColor: customColor.dashboardTextPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: BorderSide(
                      color: customColor.dashboardStrongBorderColor!,
                      width: 1.2,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  onPressed: () => context.pop(),
                  child: const Text("Cancel"),
                ),
              ),
              const SizedBox(width: 12),
              // create: accent when active, muted when inactive
              Expanded(
                child: TextButton(
                  style: TextButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    backgroundColor: customColor.dashboardAccent,
                    foregroundColor: customColor.dashboardOnAccent,
                    disabledBackgroundColor:
                        customColor.dashboardChartTrackColor,
                    disabledForegroundColor: customColor.dashboardTextSecondary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  // null = inactive style + taps ignored
                  onPressed: _canSubmit ? _submit : null,
                  child: const Text("Add to-do"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
