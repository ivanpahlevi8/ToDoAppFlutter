import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/core/widget/avatar_color.dart';
import 'package:to_do_app_flutter/core/widget/confirm_dialog.dart';
import 'package:to_do_app_flutter/features/ManageTeam/domain/entities/team_list_view_entity.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class TeamListItemWidget extends StatefulWidget {
  final TeamListViewEntity teamListViewEntity;
  final Function(int) onDelete;
  final Function(int) onLeave;
  const TeamListItemWidget({
    super.key,
    required this.teamListViewEntity,
    required this.onDelete,
    required this.onLeave,
  });

  @override
  State<TeamListItemWidget> createState() => _TeamListItemWidgetState();
}

class _TeamListItemWidgetState extends State<TeamListItemWidget> {
  bool showDescription = false;

  static const _menuBg = Color(0xFF272B4D);
  static const _menuBorder = Color(0xFF3B4070);
  static const _accent = Color(0xFFF5A524); // orange outline while open
  static const _danger = Color(0xFFFF6B6B);

  int get _teamId => widget.teamListViewEntity.teamEntity.teamId;
  String get _teamName => widget.teamListViewEntity.teamEntity.teamName;

  void _openDetail() {
    context.push('/team-detail/$_teamId');
  }

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TeamAvatar(
          id: widget.teamListViewEntity.teamEntity.teamId.toString(),
          name: widget.teamListViewEntity.teamEntity.teamName,
          size: 50,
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
                widget.teamListViewEntity.teamEntity.teamName,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: customColor.dashboardTextPrimary!,
                ),
              ),
              SizedBox(
                height: 4,
              ),
              Text(
                widget.teamListViewEntity.teamEntity.teamDescription,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: customColor.dashboardTextSecondary!,
                ),
              ),
              SizedBox(
                height: 4,
              ),
              if (widget.teamListViewEntity.isTeamLead)
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      LucideIcons.calendar,
                      color: customColor.dashboardTextSecondary!,
                      size: 14,
                    ),
                    SizedBox(
                      width: 4,
                    ),
                    Text(
                      "Created ${widget.teamListViewEntity.teamEntity.createdAt.split("T")[0]}",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: customColor.dashboardTextSecondary!,
                      ),
                    )
                  ],
                ),
              if (!widget.teamListViewEntity.isTeamLead)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // lead icon
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          LucideIcons.crown,
                          color: customColor.dashboardTextSecondary!,
                          size: 10,
                        ),
                        SizedBox(
                          width: 2,
                        ),
                        Text(
                          "Led by",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: customColor.dashboardTextSecondary!,
                          ),
                        )
                      ],
                    ),
                    Text(
                      widget.teamListViewEntity.teamLeader.userName,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: customColor.dashboardTextSecondary!,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          LucideIcons.calendar,
                          color: customColor.dashboardTextSecondary!,
                          size: 10,
                        ),
                        SizedBox(
                          width: 2,
                        ),
                        Text(
                          widget.teamListViewEntity.teamEntity.createdAt
                              .split("T")[0],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: customColor.dashboardTextSecondary!,
                          ),
                        )
                      ],
                    ),
                  ],
                )
            ],
          ),
        ),
        SizedBox(
          width: 12,
        ),
        MenuAnchor(
          alignmentOffset: const Offset(0, 8),
          style: MenuStyle(
            backgroundColor: const WidgetStatePropertyAll(_menuBg),
            elevation: const WidgetStatePropertyAll(12),
            shadowColor:
                WidgetStatePropertyAll(Colors.black.withValues(alpha: 0.5)),
            padding:
                const WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 8)),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: _menuBorder),
              ),
            ),
          ),
          menuChildren: [
            MenuItemButton(
              onPressed: _openDetail,
              style: _itemStyle(Colors.white),
              leadingIcon: const Icon(LucideIcons.arrowRight, size: 18),
              child: const Text('Open team'),
            ),
            if (widget.teamListViewEntity.isTeamLead)
              MenuItemButton(
                onPressed: () async {
                  final bool ok = await showConfirmDialog(
                    context,
                    title: "Delete team?",
                    message:
                        "\"$_teamName\" and its data will be removed for every member. This can't be undone.",
                    confirmLabel: "Delete",
                  );
                  if (ok) widget.onDelete(_teamId);
                },
                style: _itemStyle(_danger),
                leadingIcon: const Icon(LucideIcons.trash, size: 18),
                child: const Text('Delete team'),
              ),
            if (!widget.teamListViewEntity.isTeamLead)
              MenuItemButton(
                onPressed: () async {
                  final bool ok = await showConfirmDialog(
                    context,
                    title: "Leave team?",
                    message:
                        "You'll lose access to \"$_teamName\" until the leader adds you again.",
                    confirmLabel: "Leave",
                  );
                  if (ok) widget.onLeave(_teamId);
                },
                style: _itemStyle(_danger),
                leadingIcon:
                    const Icon(LucideIcons.squareArrowRightExit, size: 18),
                child: const Text('Leave team'),
              ),
          ],
          builder: (context, controller, child) {
            final isOpen = controller.isOpen;
            return Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => isOpen ? controller.close() : controller.open(),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isOpen ? _accent : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    LucideIcons.ellipsisVertical,
                    color: Colors.white70,
                    size: 20,
                  ),
                ),
              ),
            );
          },
        )
      ],
    );
  }
}

ButtonStyle _itemStyle(Color color) {
  return ButtonStyle(
    foregroundColor: WidgetStatePropertyAll(color),
    iconColor: WidgetStatePropertyAll(color),
    overlayColor: WidgetStatePropertyAll(color.withValues(alpha: 0.08)),
    padding: const WidgetStatePropertyAll(
      EdgeInsets.symmetric(horizontal: 20, vertical: 14),
    ),
    textStyle: const WidgetStatePropertyAll(
      TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
    ),
  );
}
