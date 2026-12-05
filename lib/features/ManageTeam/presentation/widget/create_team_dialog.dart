import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/features/ManageTeam/domain/entities/create_team_entity.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/controller/create_team_provider.dart';

class CreateTeamDialog extends ConsumerStatefulWidget {
  const CreateTeamDialog({super.key});

  @override
  ConsumerState<CreateTeamDialog> createState() => _CreateTeamDialogState();
}

class _CreateTeamDialogState extends ConsumerState<CreateTeamDialog> {
  // Kept in State so they survive rebuilds (e.g. when the keyboard opens).
  final TextEditingController teamNameInput = TextEditingController();
  final TextEditingController teamDescriptionInput = TextEditingController();

  // Becomes true after the first edit, so the error isn't shown on an
  // untouched field.
  bool _nameTouched = false;

  String? get _nameError {
    if (!_nameTouched) return null;
    if (teamNameInput.text.trim().isEmpty) return "Give your team name";
    return null;
  }

  bool _descTouched = false;
  String? get _descError {
    if (!_descTouched) return null;
    if (teamDescriptionInput.text.trim().isEmpty) {
      return "Give your team description";
    }
    return null;
  }

  // "Create team" is enabled only when both fields have text.
  bool get _canSubmit =>
      teamNameInput.text.trim().isNotEmpty &&
      teamDescriptionInput.text.trim().isNotEmpty;

  void _submit() {
    if (!_canSubmit) return;

    // Read the notifier before closing the sheet: after pop() this widget
    // is gone and its `ref` can no longer be used.
    final notifier = ref.read(createTeamProviderProvider.notifier);
    final createTeam = CreateTeamEntity(
      teamName: teamNameInput.text.trim(),
      teamDescription: teamDescriptionInput.text.trim(),
    );

    // Close the sheet. TeamListScreen listens to createTeamProviderProvider
    // and handles the loading dialog, the list refresh and the snackbar.
    context.pop();
    notifier.createTeam(createTeam: createTeam);
  }

  @override
  void dispose() {
    teamNameInput.dispose();
    teamDescriptionInput.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: width),
        );

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "New Team",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: customColor.dashboardTextPrimary!,
                ),
              ),
              IconButton(
                onPressed: () {
                  context.pop();
                },
                icon: Icon(
                  Icons.close,
                  size: 20,
                  color: customColor.dashboardTextPrimary!,
                ),
              )
            ],
          ),
          Text(
            "You'll be the leader of this team.",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: customColor.dashboardTextSecondary!,
            ),
          ),
          SizedBox(
            height: 16,
          ),
          Text(
            "Team name",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: customColor.dashboardTextPrimary!,
            ),
          ),
          SizedBox(
            height: 4,
          ),
          TextField(
            controller: teamNameInput,
            onChanged: (_) {
              // rebuild so the error appears / disappears while typing
              setState(() => _nameTouched = true);
            },
            autofocus: false,
            maxLength: 40,
            maxLengthEnforcement:
                MaxLengthEnforcement.enforced, // stops typing at the limit
            minLines: 1,
            maxLines: 1,
            keyboardType: TextInputType.text,
            // multiline ? TextInputType.multiline : TextInputType.text,
            textInputAction: TextInputAction.done,
            // (multiline ? TextInputAction.newline : TextInputAction.done),
            textCapitalization: TextCapitalization.none,
            cursorColor: customColor.dashboardAccent,
            style: TextStyle(
                fontSize: 16,
                height: 1.4,
                color: customColor.dashboardTextPrimary),
            decoration: InputDecoration(
              hintText: "e.g. Mobile Developer",
              hintStyle: TextStyle(
                  color: customColor.dashboardTextSecondary!
                      .withValues(alpha: 0.75)),
              filled: true,
              fillColor: customColor
                  .dashboardBackgroundColor, // darker than the sheet, so the field reads as a "well"
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
              helperText: "",
              helperMaxLines: 2,
              helperStyle: TextStyle(
                  fontSize: 12, color: customColor.dashboardTextSecondary),
              errorText: _nameError, // null = no error shown
              errorStyle:
                  TextStyle(fontSize: 12, color: customColor.errorColor!),
              counterStyle: TextStyle(
                  fontSize: 12, color: customColor.dashboardTextSecondary),
              enabledBorder: border(customColor.dashboardStrongBorderColor!, 1),
              focusedBorder: border(customColor.dashboardAccent!, 2),
              errorBorder: border(customColor.errorColor!, 2),
              focusedErrorBorder: border(customColor.errorColor!, 2),
            ),
          ),
          SizedBox(
            height: 8,
          ),
          Text(
            "Description",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: customColor.dashboardTextPrimary!,
            ),
          ),
          SizedBox(
            height: 4,
          ),
          TextField(
            controller: teamDescriptionInput,
            onChanged: (_) {
              // rebuild so the error appears / disappears while typing
              setState(() => _descTouched = true);
            },
            autofocus: false,
            maxLength: 200,
            maxLengthEnforcement:
                MaxLengthEnforcement.enforced, // stops typing at the limit
            minLines: 4,
            maxLines: 4,
            keyboardType: TextInputType.text,
            // multiline ? TextInputType.multiline : TextInputType.text,
            textInputAction: TextInputAction.done,
            // (multiline ? TextInputAction.newline : TextInputAction.done),
            textCapitalization: TextCapitalization.none,
            cursorColor: customColor.dashboardAccent,
            style: TextStyle(
                fontSize: 16,
                height: 1.4,
                color: customColor.dashboardTextPrimary),
            decoration: InputDecoration(
              hintText: "What is this team working on?",
              hintStyle: TextStyle(
                  color: customColor.dashboardTextSecondary!
                      .withValues(alpha: 0.75)),
              filled: true,
              fillColor: customColor
                  .dashboardBackgroundColor, // darker than the sheet, so the field reads as a "well"
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
              helperText: "",
              helperMaxLines: 2,
              helperStyle: TextStyle(
                  fontSize: 12, color: customColor.dashboardTextSecondary),
              errorText: _descError, // null = no error shown
              errorStyle:
                  TextStyle(fontSize: 12, color: customColor.errorColor!),
              counterStyle: TextStyle(
                  fontSize: 12, color: customColor.dashboardTextSecondary),
              enabledBorder: border(customColor.dashboardStrongBorderColor!, 1),
              focusedBorder: border(customColor.dashboardAccent!, 2),
              errorBorder: border(customColor.errorColor!, 2),
              focusedErrorBorder: border(customColor.errorColor!, 2),
            ),
          ),
          SizedBox(
            height: 8,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // cancle button: outlined, same dark "well" color as the fields
              Expanded(
                child: TextButton(
                  style: TextButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    backgroundColor: customColor.dashboardBackgroundColor,
                    foregroundColor: customColor.dashboardTextPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(
                        color: customColor.dashboardStrongBorderColor!,
                        width: 1.2,
                      ),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  onPressed: () {
                    context.pop();
                  },
                  child: Text(
                    "Cancel",
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // create button: accent when both fields are filled,
              // muted (disabled) otherwise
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
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  // null disables the button
                  onPressed: _canSubmit ? _submit : null,
                  child: Text(
                    "Create team",
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
