import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:to_do_app_flutter/core/models/user_model.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/core/widget/app_shimmer.dart';
import 'package:to_do_app_flutter/core/widget/avatar_color.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/controller/get_connection_connected_provider.dart';

class TeamMemberSelectionWidget extends ConsumerStatefulWidget {
  final Function(UserModel) onSelectUser;
  const TeamMemberSelectionWidget({super.key, required this.onSelectUser});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _TeamMemberSelectionWidgetState();
}

class _TeamMemberSelectionWidgetState
    extends ConsumerState<TeamMemberSelectionWidget> {
  @override
  void initState() {
    // init data
    Future.microtask(() {
      ref
          .read(getConnectionConnectedProviderProvider.notifier)
          .getConnectionConnectedUser(searchName: "");
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    final getConnectionConnectedProvider =
        ref.watch(getConnectionConnectedProviderProvider);

    return Container(
      // fill the parent's width even when the child is narrow (empty state)
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 18),
      decoration: BoxDecoration(
        border: Border.all(color: customColor.dashboardStrongBorderColor!),
        borderRadius: BorderRadius.all(Radius.circular(16)),
        color: customColor.dashboardBackgroundColor,
      ),
      child: getConnectionConnectedProvider.when(data: (data) {
        if (data == null) {
          return AppShimmer(
            child: ListView.builder(
              itemCount: 4,
              itemBuilder: (context, index) {
                return _teamMemberItemShimmer(customColor);
              },
            ),
          );
        }

        if (data.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "User Not Found On Connection",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: customColor.dashboardTextPrimary!,
                  ),
                ),
                SizedBox(
                  height: 4,
                ),
                Text(
                  "Try to find user on connection page",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: customColor.dashboardTextSecondary!,
                  ),
                ),
                SizedBox(
                  height: 12,
                ),
                TextButton.icon(
                  onPressed: _openSearchPeople,
                  style: TextButton.styleFrom(
                    backgroundColor: customColor.dashboardAccentSoft,
                    foregroundColor: customColor.dashboardAccentText,
                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  icon: Icon(LucideIcons.search, size: 16),
                  label: Text("Find people"),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final getData = data[index];

            return _teamMemberItem(
                getData.userModel, customColor, widget.onSelectUser);
          },
        );
      }, error: ((error, stackTrace) {
        return Text(
          "${error.toString()}, ${stackTrace.toString()}",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: customColor.errorColor!,
          ),
        );
      }), loading: () {
        return AppShimmer(
          child: ListView.builder(
            itemCount: 4,
            itemBuilder: (context, index) {
              return _teamMemberItemShimmer(customColor);
            },
          ),
        );
      }),
    );
  }

  /// Close the "Add Member" bottom sheet, then open the search people page.
  void _openSearchPeople() {
    final GoRouter router = GoRouter.of(context);

    Navigator.of(context).pop(); // close the bottom sheet

    router.push('/search-user');
  }

  Widget _teamMemberItem(
      UserModel user, AppCustomColors color, Function(UserModel) onSelectUser) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TeamAvatar(
              id: user.userId,
              name: "${user.firstName} ${user.lastName}",
              size: 45,
            ),
            SizedBox(
              width: 10,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${user.firstName} ${user.lastName}",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: color.dashboardTextPrimary!,
                    ),
                  ),
                  SizedBox(
                    height: 6,
                  ),
                  Text(
                    user.email,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: color.dashboardTextPrimary!,
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              width: 10,
            ),
            IconButton(
                onPressed: () {
                  onSelectUser(user);
                },
                icon: Icon(
                  Icons.arrow_forward_ios,
                  color: color.dashboardTextSecondary!,
                  size: 18,
                ))
          ],
        ),
        SizedBox(
          height: 3,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5.0),
          child: Divider(
            height: 12,
            thickness: 1.5,
            color: color.dashboardDividerColor!,
          ),
        ),
      ],
    );
  }

  Widget _teamMemberItemShimmer(AppCustomColors color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ShimmerBone(
              width: 45,
              height: 45,
              radius: 12,
            ),
            SizedBox(
              width: 10,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerBone(
                    height: 12,
                  ),
                  SizedBox(
                    height: 6,
                  ),
                  ShimmerBone(
                    height: 12,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 10,
            ),
            ShimmerBone(
              height: 20,
              width: 20,
              circle: true,
            ),
          ],
        ),
        SizedBox(
          height: 3,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5.0),
          child: Divider(
            height: 12,
            thickness: 1.5,
            color: color.dashboardDividerColor!,
          ),
        ),
      ],
    );
  }
}
