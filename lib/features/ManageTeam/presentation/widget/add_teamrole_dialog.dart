import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';

class AddTeamroleDialog extends ConsumerStatefulWidget {
  final Function(String) onCreateRole;
  final String teamName;
  const AddTeamroleDialog(
      {super.key, required this.onCreateRole, required this.teamName});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddTeamroleDialogState();
}

class _AddTeamroleDialogState extends ConsumerState<AddTeamroleDialog> {
  // create text input
  TextEditingController inputRoleName = TextEditingController(text: "");

  bool _nameTouched = false;

  String? get _nameError {
    if (!_nameTouched) return null;
    if (inputRoleName.text.trim().isEmpty) return "Give your role name";
    return null;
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
          // header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "New Role",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: customColor.dashboardTextPrimary!),
              ),
              IconButton(
                  onPressed: () {},
                  icon: Icon(
                    LucideIcons.x,
                    color: customColor.dashboardTextSecondary!,
                    size: 20,
                  ))
            ],
          ),
          Text(
            "A position people can take in ${widget.teamName}",
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: customColor.dashboardTextSecondary!),
          ),
          SizedBox(
            height: 16,
          ),
          Text(
            "Role name",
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
            controller: inputRoleName,
            onChanged: (_) {
              // rebuild so the error appears / disappears while typing
              setState(() => _nameTouched = true);
            },
            autofocus: false,
            maxLength: 40,
            maxLengthEnforcement: MaxLengthEnforcement.enforced,
            minLines: 1,
            maxLines: 1,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.done,
            textCapitalization: TextCapitalization.none,
            cursorColor: customColor.dashboardAccent,
            style: TextStyle(
                fontSize: 16,
                height: 1.4,
                color: customColor.dashboardTextPrimary),
            decoration: InputDecoration(
              hintText: "e.g. Back End (.Net)",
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
            height: 16,
          ),
          Text(
            "Suggestions",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: customColor.dashboardTextPrimary!,
            ),
          ),
          SizedBox(
            height: 8,
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _suggestionItems(
                "Front End",
                customColor,
              ),
              _suggestionItems(
                "UI/UX Designer",
                customColor,
              ),
              _suggestionItems(
                "QA Tester",
                customColor,
              ),
              _suggestionItems(
                "Project Manager",
                customColor,
              ),
              _suggestionItems(
                "Backend End",
                customColor,
              ),
              _suggestionItems(
                "Penetration Tester",
                customColor,
              ),
            ],
          ),
          SizedBox(
            height: 16,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // cancel: outlined, same dark "well" color as the field
              Expanded(
                child: TextButton(
                  onPressed: () {
                    context.pop();
                  },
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
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  child: Text("Cancel"),
                ),
              ),
              SizedBox(
                width: 12,
              ),
              Expanded(
                child: TextButton(
                  onPressed: () {
                    // pop the window
                    context.pop();

                    // create role name
                    widget.onCreateRole(inputRoleName.text);
                  },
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
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  child: Text("Add Role"),
                ),
              )
            ],
          ),
          SizedBox(
            height: 8,
          ),
        ],
      ),
    );
  }

  void _pickSuggestion(String name) {
    inputRoleName.value = TextEditingValue(
      text: name,
      selection: TextSelection.collapsed(offset: name.length),
    );
    setState(() => _nameTouched = true);
  }

  Widget _suggestionItems(String name, AppCustomColors color) {
    final bool selected = inputRoleName.text.trim() == name;
    final Color contentColor =
        selected ? color.dashboardAccentText! : color.dashboardTextSecondary!;

    return Material(
      color: selected ? color.dashboardAccentSoft! : Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: selected
              ? color.dashboardAccent!
              : color.dashboardStrongBorderColor!,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _pickSuggestion(name),
        splashColor: color.dashboardAccent!.withValues(alpha: 0.18),
        highlightColor: color.dashboardAccent!.withValues(alpha: 0.08),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 15),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(selected ? Icons.check : Icons.add, color: contentColor),
              SizedBox(
                width: 4,
              ),
              Text(
                name,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: contentColor,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
