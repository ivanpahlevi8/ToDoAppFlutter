import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/core/widget/app_drawer.dart';
import 'package:to_do_app_flutter/core/widget/app_shell_scaffold.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/screen/team_detail_screen.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/screen/team_list_screen.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/widget/create_team_dialog.dart';

final RouteBase teamsRoute = ShellRoute(
  builder: (context, state, child) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    final Widget body = SafeArea(
      child: Column(children: [Expanded(child: child)]),
    );

    // Team list: a main page, so it gets the menu button and the drawer.
    if (state.uri.path == '/get-all-teams') {
      return AppShellScaffold(
        title: "Your Teams",
        destination: AppDrawerDestination.teams,
        // .extended = pill-shaped FAB that grows to fit an icon + label
        // (the normal FAB is a fixed 56x56 square, so a Row overflows it)
        floatingActionButton: FloatingActionButton.extended(
          elevation: 8,
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled:
                  true, // lets the sheet grow when the keyboard opens
              useSafeArea: true,
              showDragHandle: true,
              backgroundColor: customColor.dashboardCardColor!,
              shape: const RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(28))),
              builder: (context) => Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.viewInsetsOf(context)
                        .bottom), // stays above keyboard
                child: CreateTeamDialog(),
              ),
            );
          },
          icon: Icon(
            Icons.add,
            size: 24,
            fontWeight: FontWeight.w900,
            color: customColor.textTitle!,
          ),
          label: Text(
            "add team",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: customColor.textTitle!,
            ),
          ),
        ),
        body: body,
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            // fall back to the list if there's nothing to pop
            if (context.canPop()) {
              context.pop();
            } else {
              context.go("/get-all-teams");
            }
          },
          icon: Icon(Icons.arrow_back),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: TextButton(
              style: TextButton.styleFrom(
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  minimumSize: Size.zero,
                  backgroundColor: customColor.dashboardCardColor!,
                  padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
                  )),
              onPressed: () {
                // get team id from current route
                final Map<String, String> getCurrentParam =
                    GoRouterState.of(context).pathParameters;

                String teamId = getCurrentParam["teamId"] ?? "";

                // navigate to team projects
                context.push("/team-project/$teamId");
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.folder_outlined,
                    size: 18,
                    color: customColor.dashboardAccent!,
                  ),
                  SizedBox(
                    width: 3,
                  ),
                  Text(
                    "Projects",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: customColor.dashboardAccent!,
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
      body: body,
    );
  },
  routes: [
    GoRoute(
      path: "/get-all-teams",
      builder: (context, state) => TeamListScreen(),
    ),
    GoRoute(
      path: "/team-detail/:teamId",
      builder: (context, state) {
        final id = state.pathParameters["teamId"] ?? "0";
        return TeamDetailScreen(teamId: int.parse(id));
      },
    ),
  ],
);
