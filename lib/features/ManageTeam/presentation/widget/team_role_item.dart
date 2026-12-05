import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/features/ManageTeam/domain/entities/role_team_entity.dart';

class TeamRoleItem extends StatelessWidget {
  final RoleTeamEntity roleTeam;
  final bool isTeamLeader;
  final Function(int) onRemoveTeamRole;
  const TeamRoleItem({
    super.key,
    required this.roleTeam,
    required this.isTeamLeader,
    required this.onRemoveTeamRole,
  });

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;
    return Container(
      padding: EdgeInsets.symmetric(
          vertical: isTeamLeader ? 2 : 8, horizontal: isTeamLeader ? 16 : 22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(22)),
        color: customColor.dashboardCardColor!,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            roleTeam.teamRoleName,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: customColor.textTitle!,
            ),
          ),
          if (isTeamLeader)
            SizedBox(
              width: 8,
            ),
          if (isTeamLeader)
            IconButton(
              onPressed: () {
                onRemoveTeamRole(roleTeam.teamRoleId);
              },
              icon: Icon(
                LucideIcons.x,
                color: customColor.dashboardTextSecondary!,
                size: 18,
              ),
            ),
        ],
      ),
    );
  }
}
