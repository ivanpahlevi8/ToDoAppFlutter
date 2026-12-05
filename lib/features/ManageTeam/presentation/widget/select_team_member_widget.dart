import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/controller/get_connection_connected_provider.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/widget/team_member_selection_widget.dart';

class SelectTeamMemberWidget extends ConsumerStatefulWidget {
  final Function onNext;
  const SelectTeamMemberWidget({super.key, required this.onNext});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SelectTeamMemberWidgetState();
}

class _SelectTeamMemberWidgetState
    extends ConsumerState<SelectTeamMemberWidget> {
  // lives in State so the typed text survives rebuilds
  final TextEditingController searchFriendName = TextEditingController();

  @override
  void dispose() {
    searchFriendName.dispose();
    super.dispose();
  }

  void _search() {
    final String query = searchFriendName.text.trim();
    if (query.isEmpty) return;

    FocusScope.of(context).unfocus();

    ref
        .read(getConnectionConnectedProviderProvider.notifier)
        .getConnectionConnectedUser(searchName: query);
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
                "Add Member",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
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
              )
            ],
          ),
          Text(
            "Pick someone you're connected with",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: customColor.dashboardTextSecondary!,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: searchFriendName,
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _search(),
            autofocus: false,
            maxLength: 40,
            maxLengthEnforcement: MaxLengthEnforcement.enforced,
            minLines: 1,
            maxLines: 1,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.search,
            textCapitalization: TextCapitalization.none,
            cursorColor: customColor.dashboardAccent,
            style: TextStyle(
                fontSize: 16,
                height: 1.4,
                color: customColor.dashboardTextPrimary),
            decoration: InputDecoration(
              hintText: "Search by name",
              hintStyle: TextStyle(
                  color: customColor.dashboardTextSecondary!
                      .withValues(alpha: 0.75)),
              prefixIcon: Icon(
                LucideIcons.search,
                size: 20,
                color: customColor.dashboardTextSecondary!,
              ),
              suffixIcon: searchFriendName.text.isEmpty
                  ? null
                  : IconButton(
                      onPressed: () {
                        setState(searchFriendName.clear);

                        ref
                            .read(
                                getConnectionConnectedProviderProvider.notifier)
                            .getConnectionConnectedUser(searchName: "");
                      },
                      icon: Icon(
                        LucideIcons.x,
                        size: 18,
                        color: customColor.dashboardTextSecondary!,
                      ),
                    ),
              filled: true,
              fillColor: customColor
                  .dashboardBackgroundColor, // darker than the sheet, so the field reads as a "well"
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
              helperText: "Press search on your keyboard to find people",
              helperStyle: TextStyle(
                  fontSize: 12, color: customColor.dashboardTextSecondary),
              counterStyle: TextStyle(
                  fontSize: 12, color: customColor.dashboardTextSecondary),
              enabledBorder: border(customColor.dashboardStrongBorderColor!, 1),
              focusedBorder: border(customColor.dashboardAccent!, 2),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
              height: 250,
              child: TeamMemberSelectionWidget(
                onSelectUser: (user) {
                  widget.onNext(user);
                },
              )),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
