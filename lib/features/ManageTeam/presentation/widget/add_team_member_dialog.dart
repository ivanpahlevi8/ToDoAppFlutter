import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:to_do_app_flutter/core/models/user_model.dart';
import 'package:to_do_app_flutter/features/ManageTeam/domain/entities/team_entity.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/widget/select_team_member_role_widget.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/widget/select_team_member_widget.dart';

class AddTeamMemberDialog extends ConsumerStatefulWidget {
  final TeamEntity teamEntity;
  const AddTeamMemberDialog({
    super.key,
    required this.teamEntity,
  });

  @override
  ConsumerState<AddTeamMemberDialog> createState() =>
      _AddTeamMemberDialogState();
}

class _AddTeamMemberDialogState extends ConsumerState<AddTeamMemberDialog> {
  UserModel? _selectedUser;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _selectedUser == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _selectedUser = null);
      },
      child: AnimatedSize(
        // sheet height animates between steps
        duration: const Duration(milliseconds: 220),
        child: AnimatedSwitcher(
          // content fades/slides between steps
          duration: const Duration(milliseconds: 220),
          child: _selectedUser == null
              ? SelectTeamMemberWidget(
                  key: const ValueKey('member'),
                  onNext: (user) =>
                      setState(() => _selectedUser = user), // the ">" button
                )
              : SelectTeamMemberRoleWidget(
                  onBack: () {
                    setState(() {
                      _selectedUser = null;
                    });
                  },
                  selectedUser: _selectedUser!,
                  teamEntity: widget.teamEntity,
                ),
        ),
      ),
    );
  }
}
