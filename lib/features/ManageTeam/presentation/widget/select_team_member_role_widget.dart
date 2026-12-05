import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:to_do_app_flutter/core/models/user_model.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/core/widget/app_shimmer.dart';
import 'package:to_do_app_flutter/core/widget/avatar_color.dart';
import 'package:to_do_app_flutter/features/ManageTeam/domain/entities/role_team_entity.dart';
import 'package:to_do_app_flutter/features/ManageTeam/domain/entities/team_entity.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/controller/assign_user_team_provider.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/controller/get_team_roles_provider.dart';

class SelectTeamMemberRoleWidget extends ConsumerStatefulWidget {
  final Function onBack;
  final UserModel selectedUser;
  final TeamEntity teamEntity;
  const SelectTeamMemberRoleWidget({
    super.key,
    required this.onBack,
    required this.selectedUser,
    required this.teamEntity,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SelectTeamMemberRoleWidgetState();
}

class _SelectTeamMemberRoleWidgetState
    extends ConsumerState<SelectTeamMemberRoleWidget> {
  // state variable
  int selectedRole = -1;

  // -1 = no role picked yet, so "Add To Team" stays disabled
  bool get _canSubmit => selectedRole != -1;

  @override
  void initState() {
    // init team role data
    Future.microtask(() {
      ref
          .read(getTeamRolesProviderProvider.notifier)
          .getTeamRoles(teamId: widget.teamEntity.teamId);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    final teamRolesProvider = ref.watch(getTeamRolesProviderProvider);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // create header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IconButton(
                        style: IconButton.styleFrom(
                          minimumSize: Size.zero,
                          padding: EdgeInsets.all(4),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        onPressed: () {
                          widget.onBack();
                        },
                        icon: Icon(
                          Icons.arrow_back,
                          color: customColor.dashboardTextPrimary!,
                          size: 24,
                        ),
                      ),
                      SizedBox(
                        width: 8,
                      ),
                      Text(
                        "Choose roles",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: customColor.dashboardTextPrimary!,
                        ),
                      )
                    ],
                  ),
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: Icon(
                      LucideIcons.x,
                      color: customColor.dashboardTextSecondary!,
                      size: 20,
                    ),
                  )
                ],
              ),
              Text(
                "What will they do on ${widget.teamEntity.teamName} ?",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: customColor.dashboardTextSecondary!,
                ),
              ),
              SizedBox(
                height: 8,
              ),
              Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // selected user view
                    Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: customColor.dashboardStrongBorderColor!,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                        color: customColor.dashboardBackgroundColor!,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TeamAvatar(
                            id: widget.selectedUser.userId,
                            name:
                                "${widget.selectedUser.firstName} ${widget.selectedUser.lastName}",
                            size: 45,
                            circle: true,
                          ),
                          SizedBox(
                            width: 12,
                          ),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${widget.selectedUser.firstName} ${widget.selectedUser.lastName}",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: customColor.dashboardTextPrimary!,
                                  ),
                                ),
                                SizedBox(
                                  height: 4,
                                ),
                                Text(
                                  widget.selectedUser.email,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: customColor.dashboardTextSecondary!,
                                  ),
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 4,
                          ),
                          TextButton(
                              onPressed: () {
                                widget.onBack();
                              },
                              child: Text(
                                "Change",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: customColor.dashboardAccentText!,
                                ),
                              ))
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 16,
                    ),
                    Text(
                      "Team roles",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: customColor.dashboardTextSecondary!,
                      ),
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Container(
                      height: 220,
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: customColor.dashboardStrongBorderColor!,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                        color: customColor.dashboardBackgroundColor!,
                      ),
                      child: teamRolesProvider.when(
                        data: (data) {
                          if (data == null) {
                            return AppShimmer(
                              child: ListView.builder(
                                itemCount: 4,
                                itemBuilder: (context, index) {
                                  return Column(
                                    children: [
                                      _selectableRowShimmer(customColor),
                                      if (!(index == (4 - 1)))
                                        SizedBox(
                                          height: 10,
                                        ),
                                    ],
                                  );
                                },
                              ),
                            );
                          }

                          // check data length
                          if (data.isEmpty) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "No roles yet",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w900,
                                      color: customColor.dashboardTextPrimary!,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 4,
                                  ),
                                  Text(
                                    "Try to add a new role to this team",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color:
                                          customColor.dashboardTextSecondary!,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }

                          return ListView.builder(
                            itemCount: data.length,
                            itemBuilder: (context, index) {
                              // get data
                              final getData = data[index];

                              return Column(
                                children: [
                                  _selectableRow(
                                      roleTeam: getData,
                                      customColor: customColor),
                                  if (!(index == (data.length - 1)))
                                    SizedBox(
                                      height: 10,
                                    ),
                                ],
                              );
                            },
                          );
                        },
                        error: (error, stackTrace) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  error.toString(),
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                    color: customColor.errorColor!,
                                  ),
                                ),
                                SizedBox(
                                  height: 4,
                                ),
                                Text(
                                  stackTrace.toString(),
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: customColor.errorColor!,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                        loading: () {
                          return AppShimmer(
                            child: ListView.builder(
                              itemCount: 4,
                              itemBuilder: (context, index) {
                                return Column(
                                  children: [
                                    _selectableRowShimmer(customColor),
                                    if (!(index == (4 - 1)))
                                      SizedBox(
                                        height: 10,
                                      ),
                                  ],
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 16,
        ),
        Divider(
          height: 12,
          thickness: 1.5,
          color: customColor.dashboardDividerColor!,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${widget.selectedUser.firstName} ${widget.selectedUser.lastName} will see ${widget.teamEntity.teamName} under \"Teams you're in\"",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: customColor.dashboardTextSecondary!,
                ),
              ),
              SizedBox(
                height: 8,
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
                      onPressed: _canSubmit
                          ? () {
                              // pop the bottom modal
                              context.pop();

                              // assign user to team
                              ref
                                  .read(assignUserTeamProviderProvider.notifier)
                                  .assigUserToTeam(
                                      userId: widget.selectedUser.userId,
                                      teamId: widget.teamEntity.teamId,
                                      teamRoleId: selectedRole);
                            }
                          : null,
                      style: TextButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        backgroundColor: customColor.dashboardAccent,
                        foregroundColor: customColor.dashboardOnAccent,
                        disabledBackgroundColor:
                            customColor.dashboardChartTrackColor,
                        disabledForegroundColor:
                            customColor.dashboardTextSecondary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      child: Text("Add To Team"),
                    ),
                  )
                ],
              ),
            ],
          ),
        )
      ],
    );
  }

  // draw selectable row
  Widget _selectableRow(
      {required RoleTeamEntity roleTeam,
      required AppCustomColors customColor}) {
    final isSelected = roleTeam.teamRoleId == selectedRole;

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // check button with clickable
            InkWell(
              onTap: () {
                setState(() {
                  selectedRole = roleTeam.teamRoleId;
                });
              },
              splashColor: customColor.dashboardAccent!.withValues(alpha: 0.18),
              highlightColor:
                  customColor.dashboardAccent!.withValues(alpha: 0.08),
              child: Container(
                  padding: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                  decoration: BoxDecoration(
                      border: isSelected
                          ? null
                          : Border.all(
                              color: customColor.dashboardStatusToDo!,
                              width: 1.5),
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                      color: isSelected ? customColor.dashboardAccent! : null),
                  child: isSelected
                      ? Icon(
                          LucideIcons.check,
                          color: customColor.dashboardCardColor!,
                          size: 16,
                        )
                      : SizedBox(
                          width: 13,
                          height: 13,
                        )),
            ),
            SizedBox(
              width: 12,
            ),
            Text(
              roleTeam.teamRoleName,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: customColor.dashboardTextPrimary!,
              ),
            )
          ],
        ),
        SizedBox(
          height: 6,
        ),
        Divider(
          height: 12,
          thickness: 1.5,
          color: customColor.dashboardDividerColor!,
        ),
      ],
    );
  }

  Widget _selectableRowShimmer(AppCustomColors customColor) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // check button with clickable
            ShimmerBone(
              width: 26,
              height: 26,
              radius: 9,
            ),
            SizedBox(
              width: 12,
            ),
            ShimmerBone(
              width: 100,
              height: 20,
            ),
          ],
        ),
        SizedBox(
          height: 6,
        ),
        Divider(
          height: 12,
          thickness: 1.5,
          color: customColor.dashboardDividerColor!,
        ),
      ],
    );
  }
}
