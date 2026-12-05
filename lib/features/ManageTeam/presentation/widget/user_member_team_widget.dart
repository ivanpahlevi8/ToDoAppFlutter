import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/core/widget/avatar_color.dart';
import 'package:to_do_app_flutter/features/ManageTeam/domain/entities/user_team_member_entity.dart';

class UserMemberTeamWidget extends StatelessWidget {
  final UserTeamMemberEntity userMember;
  final bool isTeamLead;
  final String loginUserId;
  final Function(String) onRemoveUser;
  final Function onLeaveUser;
  final Function(String) onUserDetail;
  const UserMemberTeamWidget({
    super.key,
    required this.userMember,
    required this.isTeamLead,
    required this.loginUserId,
    required this.onRemoveUser,
    required this.onLeaveUser,
    required this.onUserDetail,
  });

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    const _menuBg = Color(0xFF272B4D);
    const _menuBorder = Color(0xFF3B4070);
    const _accent = Color(0xFFF5A524); // orange outline while open
    const _danger = Color(0xFFFF6B6B);

    Future<bool> _confirm({
      required String title,
      required String message,
      required String confirmLabel,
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
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: _danger,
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

      return result ?? false;
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TeamAvatar(
                  id: userMember.userId,
                  name: "${userMember.firstName} ${userMember.lastName}",
                  circle: true,
                  size: 50,
                ),
                SizedBox(
                  width: 12,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${userMember.firstName} ${userMember.lastName}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: customColor.dashboardTextPrimary!,
                      ),
                    ),
                    SizedBox(
                      height: 4,
                    ),
                    Text(
                      userMember.email,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: customColor.dashboardTextSecondary!,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            MenuAnchor(
              alignmentOffset: const Offset(0, 8),
              style: MenuStyle(
                backgroundColor: const WidgetStatePropertyAll(_menuBg),
                elevation: const WidgetStatePropertyAll(12),
                shadowColor:
                    WidgetStatePropertyAll(Colors.black.withValues(alpha: 0.5)),
                padding: const WidgetStatePropertyAll(
                    EdgeInsets.symmetric(vertical: 8)),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: _menuBorder),
                  ),
                ),
              ),
              menuChildren: [
                MenuItemButton(
                  onPressed: () {},
                  style: _itemStyle(Colors.white),
                  leadingIcon: const Icon(Icons.person, size: 18),
                  child: const Text('View profile'),
                ),
                MenuItemButton(
                  onPressed: () async {
                    final bool ok = await _confirm(
                      title: "Delete team?",
                      message:
                          "\"${userMember.firstName}\" will be removed from team. This can't be undone.",
                      confirmLabel: "Delete",
                    );

                    if (ok) {
                      // remove from team
                    }
                  },
                  style: _itemStyle(_danger),
                  leadingIcon: const Icon(Icons.person_off_outlined, size: 18),
                  child: const Text('Remove from team'),
                ),
              ],
              builder: (context, controller, child) {
                final isOpen = controller.isOpen;
                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () =>
                        isOpen ? controller.close() : controller.open(),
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
          height: 6,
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
