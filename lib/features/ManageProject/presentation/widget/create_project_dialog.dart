import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/core/widget/app_shimmer.dart';
import 'package:to_do_app_flutter/core/widget/avatar_color.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/create_project_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/create_project_team_provider.dart';
import 'package:to_do_app_flutter/features/ManageTeam/domain/entities/team_entity.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/controller/get_team_detail_provider.dart';

class CreateProjectDialog extends ConsumerStatefulWidget {
  final int teamId;
  const CreateProjectDialog({super.key, required this.teamId});

  @override
  ConsumerState<CreateProjectDialog> createState() =>
      _CreateProjectDialogState();
}

class _CreateProjectDialogState extends ConsumerState<CreateProjectDialog> {
  // inputs live in State (not in build) so typed text survives rebuilds
  final TextEditingController projectName = TextEditingController();
  final TextEditingController projectDescription = TextEditingController();

  bool _nameTouched = false;

  String? get _nameError {
    if (!_nameTouched) return null;
    if (projectName.text.trim().isEmpty) return "Give your project a name";
    return null;
  }

  bool _descriptionTouched = false;

  String? get _descriptionError {
    if (!_descriptionTouched) return null;
    if (projectDescription.text.trim().isEmpty) {
      return "Give your project a description";
    }
    return null;
  }

  // both fields are required, so the button is active only when both have text
  bool get _canSubmit =>
      projectName.text.trim().isNotEmpty &&
      projectDescription.text.trim().isNotEmpty;

  void _submit() {
    // create project
    CreateProjectEntity createProjectEntity = CreateProjectEntity(
        projectName: projectName.text,
        projectDescription: projectDescription.text,
        projectUserLeadId: "",
        projectStatus: "",
        projectTeamId: widget.teamId);

    // create project
    ref
        .read(createProjectTeamProviderProvider.notifier)
        .createProjectTeam(createProject: createProjectEntity);

    context.pop();
  }

  @override
  void dispose() {
    projectName.dispose();
    projectDescription.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // init team
    Future.microtask(() {
      ref
          .read(getTeamDetailProviderProvider.notifier)
          .getTeamDetail(teamId: widget.teamId);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: width),
        );

    // watch for teamd detail
    final teamDetailProvider = ref.watch(getTeamDetailProviderProvider);

    return SingleChildScrollView(
      padding: EdgeInsetsGeometry.symmetric(vertical: 8, horizontal: 12),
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
                "New project",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: customColor.dashboardTextPrimary!,
                ),
              ),
              IconButton(
                onPressed: () {
                  context.pop();
                },
                icon: Icon(
                  LucideIcons.x,
                  color: customColor.dashboardTextSecondary!,
                  size: 20,
                ),
              )
            ],
          ),
          SizedBox(
            height: 4,
          ),
          teamDetailProvider.when(data: (data) {
            if (data == null) {
              return AppShimmer(child: _teamHeaderShimmer());
            }

            return _teamHeader(data.teamEntity, customColor);
          }, error: (error, stackTrace) {
            return Text(
              "${error.toString()} ${stackTrace.toString()}",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: customColor.errorColor!,
              ),
            );
          }, loading: () {
            return AppShimmer(child: _teamHeaderShimmer());
          }),
          // project name input
          SizedBox(
            height: 16,
          ),
          Text(
            "Project name",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: customColor.dashboardTextPrimary!,
            ),
          ),
          SizedBox(
            height: 4,
          ),
          TextField(
            controller: projectName,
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
              hintText: "e.g. Mobile App Revamp",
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
          // project name description
          SizedBox(
            height: 10,
          ),
          Text(
            "Project name",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: customColor.dashboardTextPrimary!,
            ),
          ),
          SizedBox(
            height: 4,
          ),
          TextField(
            controller: projectDescription,
            onChanged: (_) {
              // rebuild so the error appears / disappears while typing
              setState(() => _descriptionTouched = true);
            },
            autofocus: false,
            maxLength: 40,
            maxLengthEnforcement: MaxLengthEnforcement.enforced,
            minLines: 5,
            maxLines: 5,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.done,
            textCapitalization: TextCapitalization.none,
            cursorColor: customColor.dashboardAccent,
            style: TextStyle(
                fontSize: 16,
                height: 1.4,
                color: customColor.dashboardTextPrimary),
            decoration: InputDecoration(
              hintText: "What is this project about?",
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
              errorText: _descriptionError, // null = no error shown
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
              // cancel button: outlined, same dark "well" color as the fields
              Expanded(
                child: TextButton(
                  style: TextButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    backgroundColor: customColor.dashboardBackgroundColor,
                    foregroundColor: customColor.dashboardTextPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(12),
                      ),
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
                  onPressed: () {
                    context.pop();
                  },
                  child: Text("Cancel"),
                ),
              ),
              SizedBox(
                width: 12,
              ),
              // create button: accent when active, muted when inactive
              Expanded(
                child: TextButton(
                  style: TextButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    // active
                    backgroundColor: customColor.dashboardAccent,
                    foregroundColor: customColor.dashboardOnAccent,
                    // inactive (used automatically when onPressed is null)
                    disabledBackgroundColor:
                        customColor.dashboardChartTrackColor,
                    disabledForegroundColor: customColor.dashboardTextSecondary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(12),
                      ),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  // null = inactive style + taps ignored
                  onPressed: _canSubmit ? _submit : null,
                  // no color on the Text, so the button can switch
                  // between foregroundColor / disabledForegroundColor
                  child: Text("Create project"),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _teamHeader(TeamEntity team, AppCustomColors customColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TeamAvatar(
          id: team.teamId.toString(),
          name: team.teamName,
          size: 35,
        ),
        SizedBox(
          width: 10,
        ),
        Text(
          "In",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: customColor.dashboardTextSecondary!,
          ),
        ),
        SizedBox(
          width: 3,
        ),
        Text(
          team.teamName,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: customColor.dashboardTextPrimary!,
          ),
        ),
      ],
    );
  }

  Widget _teamHeaderShimmer() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ShimmerBone(
          width: 35,
          height: 35,
        ),
        SizedBox(
          width: 10,
        ),
        ShimmerBone(
          width: 200,
          height: 20,
        )
      ],
    );
  }
}
