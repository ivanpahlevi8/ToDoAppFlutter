import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/core/widget/avatar_color.dart';
import 'package:to_do_app_flutter/core/widget/confirm_dialog.dart';
import 'package:to_do_app_flutter/core/widget/dashed_border_container.dart';
import 'package:to_do_app_flutter/features/ManageTeam/domain/entities/role_team_input_entity.dart';
import 'package:to_do_app_flutter/features/ManageTeam/domain/entities/team_list_view_entity.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/widget/add_team_member_dialog.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/widget/add_teamrole_dialog.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/widget/team_role_item.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/widget/user_member_team_widget.dart';

class TeamDetailPage extends StatefulWidget {
  final TeamListViewEntity teamDetail;
  final Function(String) onUserDetail;
  final Function(String) onRemoveUser;
  final Function(int) onDeleteTeam;
  final Function(int) onLeaveGroup;
  final Function(RoleTeamInputEntity) onCreateRoleTeam;
  final Function(int) onRemoveTeamRole;
  const TeamDetailPage({
    super.key,
    required this.teamDetail,
    required this.onUserDetail,
    required this.onRemoveUser,
    required this.onDeleteTeam,
    required this.onLeaveGroup,
    required this.onCreateRoleTeam,
    required this.onRemoveTeamRole,
  });

  @override
  State<TeamDetailPage> createState() => _TeamDetailPageState();
}

class _TeamDetailPageState extends State<TeamDetailPage> {
  bool showTeamDescription = false;

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    return Column(
      children: [
        // everything that scrolls
        Expanded(
          child: _buildScrollContent(customColor),
        ),

        // fixed at the bottom, doesn't scroll with the content
        _buildBottomAction(customColor),
      ],
    );
  }

  Widget _buildBottomAction(AppCustomColors customColor) {
    final bool isLead = widget.teamDetail.isTeamLead;
    final int teamId = widget.teamDetail.teamEntity.teamId;
    final String teamName = widget.teamDetail.teamEntity.teamName;
    final Color danger = customColor.errorColor!;

    return Container(
      decoration: BoxDecoration(
        // thin line so the button reads as separate from the content
        border: Border(
          top: BorderSide(color: customColor.dashboardDividerColor!),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: OutlinedButton.icon(
            onPressed: () async {
              final bool ok = await showConfirmDialog(
                context,
                title: isLead ? "Delete team?" : "Leave team?",
                message: isLead
                    ? "\"$teamName\" and its data will be removed for every member. This can't be undone."
                    : "You'll lose access to \"$teamName\" until the leader adds you again.",
                confirmLabel: isLead ? "Delete" : "Leave",
              );
              if (!ok) return;

              if (isLead) {
                widget.onDeleteTeam(teamId);
              } else {
                widget.onLeaveGroup(teamId);
              }
            },
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              foregroundColor: danger,
              backgroundColor: danger.withValues(alpha: 0.08),
              side:
                  BorderSide(color: danger.withValues(alpha: 0.6), width: 1.2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            icon: Icon(
              isLead ? LucideIcons.trash : LucideIcons.squareArrowRightExit,
              size: 18,
            ),
            label: Text(isLead ? "Delete team" : "Leave team"),
          ),
        ),
      ),
    );
  }

  Widget _buildScrollContent(AppCustomColors customColor) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // team header
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TeamAvatar(
                id: widget.teamDetail.teamEntity.teamId.toString(),
                name: widget.teamDetail.teamEntity.teamName,
                size: 70,
              ),
              SizedBox(
                width: 18,
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.teamDetail.teamEntity.teamName,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: customColor.dashboardTextPrimary!,
                      ),
                    ),
                    SizedBox(
                      height: 3,
                    ),
                    if (widget.teamDetail.isTeamLead)
                      Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                          color: customColor.dashboardCardColor!,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              LucideIcons.crown,
                              color: customColor.dashboardAccentText!,
                              fontWeight: FontWeight.w900,
                              size: 14,
                            ),
                            SizedBox(
                              width: 3,
                            ),
                            Text(
                              "You lead this team",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                                color: customColor.dashboardAccentText!,
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (!widget.teamDetail.isTeamLead)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 8, horizontal: 12),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12)),
                              color: customColor.dashboardChipNeutralBg!,
                            ),
                            child: Text(
                              "Member",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                                color: customColor.dashboardChipNeutralText!,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 18,
                          ),
                          Text(
                            "Created ${_formatDate(widget.teamDetail.teamEntity.createdAt)}",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                              color: customColor.dashboardTextSecondary!,
                            ),
                          )
                        ],
                      ),
                    if (widget.teamDetail.isTeamLead)
                      SizedBox(
                        height: 4,
                      ),
                    if (widget.teamDetail.isTeamLead)
                      Text(
                        "Created ${_formatDate(widget.teamDetail.teamEntity.createdAt)}",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color: customColor.dashboardTextSecondary!,
                        ),
                      )
                  ],
                ),
              )
            ],
          ),
          SizedBox(
            height: 16,
          ),
          Text(
            widget.teamDetail.teamEntity.teamDescription,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: customColor.dashboardTextPrimary!,
            ),
          ),
          SizedBox(
            height: 28,
          ),

          // team leader information section
          Text(
            "Team leader",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: customColor.dashboardTextPrimary!,
            ),
          ),
          SizedBox(
            height: 8,
          ),
          if (widget.teamDetail.isTeamLead)
            Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                color: customColor.dashboardCardColor!,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TeamAvatar(
                    id: widget.teamDetail.teamLeader.userId,
                    name:
                        "${widget.teamDetail.teamLeader.firstName} ${widget.teamDetail.teamLeader.firstName}",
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "${widget.teamDetail.teamLeader.firstName} ${widget.teamDetail.teamLeader.firstName}",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                color: customColor.dashboardTextPrimary!,
                              ),
                            ),
                            SizedBox(
                              width: 6,
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 3, horizontal: 12),
                              decoration: BoxDecoration(
                                color: customColor.dashboardChipNeutralBg,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12)),
                              ),
                              child: Text(
                                "You",
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: customColor.dashboardChipNeutralText!,
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 2,
                        ),
                        Text(
                          "@${widget.teamDetail.teamLeader.userName}",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: customColor.dashboardTextSecondary!,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          if (!widget.teamDetail.isTeamLead)
            Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                color: customColor.dashboardCardColor!,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TeamAvatar(
                            id: widget.teamDetail.teamLeader.userId,
                            name:
                                "${widget.teamDetail.teamLeader.firstName} ${widget.teamDetail.teamLeader.firstName}",
                            circle: true,
                          ),
                          SizedBox(
                            width: 12,
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${widget.teamDetail.teamLeader.firstName} ${widget.teamDetail.teamLeader.firstName}",
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: customColor.dashboardTextPrimary!,
                                ),
                              ),
                              SizedBox(
                                height: 2,
                              ),
                              Text(
                                "@${widget.teamDetail.teamLeader.userName}",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: customColor.dashboardTextSecondary!,
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.arrow_forward_ios,
                          color: customColor.dashboardTextPrimary!,
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 4,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: Divider(
                      height: 12,
                      thickness: 1.5,
                      color: customColor.dashboardDividerColor!,
                    ),
                  ),
                  SizedBox(
                    height: 4,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // icon and email
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.mail_outline,
                              size: 22,
                              color: customColor.dashboardTextSecondary!,
                            ),
                            Text(
                              widget.teamDetail.teamLeader.email,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: customColor.dashboardTextPrimary!,
                              ),
                            )
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                                onPressed: () {},
                                child: Text(
                                  "Email",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: customColor.dashboardAccentText!,
                                  ),
                                ))
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 4,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: Divider(
                      height: 12,
                      thickness: 1.5,
                      color: customColor.dashboardDividerColor!,
                    ),
                  ),
                  SizedBox(
                    height: 4,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // icon and email
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.phone,
                              size: 22,
                              color: customColor.dashboardTextSecondary!,
                            ),
                            Text(
                              widget.teamDetail.teamLeader.phoneNumber,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: customColor.dashboardTextPrimary!,
                              ),
                            )
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                                onPressed: () {},
                                child: Text(
                                  "Call",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: customColor.dashboardAccentText!,
                                  ),
                                ))
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),

          SizedBox(
            height: 24,
          ),

          // roles section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Roles",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: customColor.dashboardTextPrimary!,
                    ),
                  ),
                  SizedBox(
                    width: 6,
                  ),
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: customColor.dashboardCardColor!,
                    ),
                    child: Text(
                      widget.teamDetail.teamEntity.teamRoles!.length.toString(),
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: customColor.dashboardTextSecondary!),
                    ),
                  )
                ],
              ),
              if (widget.teamDetail.isTeamLead)
                TextButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        useSafeArea: true,
                        showDragHandle: true,
                        backgroundColor: customColor.dashboardCardColor!,
                        shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                                top: Radius.circular(28))),
                        builder: (context) => Padding(
                          padding: EdgeInsets.only(
                              bottom: MediaQuery.viewInsetsOf(context)
                                  .bottom), // stays above keyboard
                          child: AddTeamroleDialog(
                            onCreateRole: (teamRole) {
                              // create role object
                              RoleTeamInputEntity roleTeam =
                                  RoleTeamInputEntity(
                                      teamId:
                                          widget.teamDetail.teamEntity.teamId,
                                      roleName: teamRole);

                              // insert role
                              widget.onCreateRoleTeam(roleTeam);
                            },
                            teamName: widget.teamDetail.teamEntity.teamName,
                          ),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add,
                          size: 16,
                          color: customColor.dashboardAccentText!,
                        ),
                        SizedBox(
                          width: 4,
                        ),
                        Text(
                          "Add role",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: customColor.dashboardAccentText!,
                          ),
                        )
                      ],
                    ))
            ],
          ),
          if (widget.teamDetail.teamEntity.teamRoles!.isNotEmpty)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ...widget.teamDetail.teamEntity.teamRoles!.map((element) {
                  return TeamRoleItem(
                      roleTeam: element,
                      isTeamLeader: widget.teamDetail.isTeamLead,
                      onRemoveTeamRole: (roleId) {
                        widget.onRemoveTeamRole(roleId);
                      });
                })
              ],
            ),
          if (!widget.teamDetail.teamEntity.teamRoles!.isNotEmpty)
            DashedBorderContainer(
              width: double.infinity,
              color: customColor.dashboardTextSecondary!,
              strokeWidth: 1.2,
              dashLength: 6,
              gapLength: 4,
              radius: 14,
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
              child: Column(
                children: [
                  Text(
                    "No roles yet",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: customColor.dashboardTextPrimary!,
                    ),
                  ),
                  SizedBox(
                    height: 3,
                  ),
                  Text(
                    "${widget.teamDetail.teamLeader.userName} can add roles to this team",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: customColor.dashboardTextSecondary!,
                    ),
                  ),
                ],
              ),
            ),
          SizedBox(
            height: 24,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Members",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: customColor.dashboardTextPrimary!,
                    ),
                  ),
                  SizedBox(
                    width: 6,
                  ),
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: customColor.dashboardCardColor!,
                    ),
                    child: Text(
                      widget.teamDetail.teamEntity.teamRoles!.length.toString(),
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: customColor.dashboardTextSecondary!),
                    ),
                  )
                ],
              ),
              if (widget.teamDetail.isTeamLead)
                TextButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        useSafeArea: true,
                        showDragHandle: true,
                        backgroundColor: customColor.dashboardCardColor!,
                        shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                                top: Radius.circular(28))),
                        builder: (context) => Padding(
                          padding: EdgeInsets.only(
                              bottom: MediaQuery.viewInsetsOf(context)
                                  .bottom), // stays above keyboard
                          child: AddTeamMemberDialog(
                            teamEntity: widget.teamDetail.teamEntity,
                          ),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add,
                          size: 16,
                          color: customColor.dashboardAccentText!,
                        ),
                        SizedBox(
                          width: 4,
                        ),
                        Text(
                          "Add Member",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: customColor.dashboardAccentText!,
                          ),
                        )
                      ],
                    ))
            ],
          ),
          SizedBox(
            height: 8,
          ),
          if (widget.teamDetail.teamEntity.userMembers!.isNotEmpty)
            Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  color: customColor.dashboardCardColor!,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ...widget.teamDetail.teamEntity.userMembers!.map((e) {
                      return UserMemberTeamWidget(
                          userMember: e,
                          isTeamLead: widget.teamDetail.isTeamLead,
                          loginUserId: widget.teamDetail.loginUserId,
                          onRemoveUser: (userId) {},
                          onLeaveUser: (userId) {},
                          onUserDetail: (userId) {});
                    })
                  ],
                )),
          if (widget.teamDetail.teamEntity.userMembers!.isEmpty)
            DashedBorderContainer(
              width: double.infinity,
              color: customColor.dashboardTextSecondary!,
              strokeWidth: 1.2,
              dashLength: 6,
              gapLength: 4,
              radius: 14,
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
              child: Column(
                children: [
                  Text(
                    "No members yet",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: customColor.dashboardTextPrimary!,
                    ),
                  ),
                  SizedBox(
                    height: 3,
                  ),
                  Text(
                    "${widget.teamDetail.teamLeader.userName} can add member to this team",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: customColor.dashboardTextSecondary!,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// "2026-07-17T10:20:00" -> "17 Jul 2026".
/// Falls back to the raw text if the string isn't a valid date.
String _formatDate(String isoDate) {
  final DateTime? date = DateTime.tryParse(isoDate);
  if (date == null) return isoDate;
  return DateFormat('d MMM yyyy').format(date.toLocal());
}
