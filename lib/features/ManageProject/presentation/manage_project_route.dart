import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/screen/project_detail_screen.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/screen/project_detail_todo_screen.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/screen/project_list_teams_screen.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/widget/create_project_dialog.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/widget/create_todo_dialog.dart';

final RouteBase manageProjectRoute = ShellRoute(
  builder: (context, state, child) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    // the shell is shared, so pick the title from the current route
    final bool isProjectDetail = state.pathParameters["projectId"] != null;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        title: Text(
          isProjectDetail ? "Project Detail" : "Team Projects",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: customColor.textTitle!,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
          elevation: 8,
          backgroundColor: customColor.dashboardAccent!,
          foregroundColor: customColor.dashboardOnAccent!,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          icon: Icon(
            isProjectDetail ? LucideIcons.listPlus : LucideIcons.folderPlus,
            size: 22,
          ),
          label: Text(
            isProjectDetail ? "Add to-do" : "New project",
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          onPressed: () {
            // the shell is shared by both pages, so pick the dialog
            // based on which route is currently showing
            final String? getProjectId = state.pathParameters["projectId"];

            if (getProjectId != null) {
              // on project detail: show create to-do dialog
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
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
                  child: CreateToDoDialog(
                    projectId: int.parse(getProjectId),
                  ),
                ),
              );
              return;
            }

            // get team id from route
            String getTeamId = state.pathParameters["teamId"] ?? "0";

            // on project list: show create project dialog
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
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
                child: CreateProjectDialog(
                  teamId: int.parse(getTeamId),
                ),
              ),
            );
          }),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: child),
          ],
        ),
      ),
    );
  },
  routes: [
    GoRoute(
      path: "/team-project/:teamId",
      builder: (context, state) {
        final id = state.pathParameters["teamId"] ?? "0";
        return ProjectListTeamsScreen(teamId: int.parse(id));
      },
    ),
    GoRoute(
        path: "/project-detail/:projectId",
        builder: (context, state) {
          final id = state.pathParameters["projectId"] ?? "0";
          return ProjectDetailScreen(projectId: int.parse(id));
        })
  ],
);

final RouteBase projectToDoDetailRoute = GoRoute(
  path: "/project-detail/:projectId/todo/:toDoId",
  builder: (context, state) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;
    final String projectId = state.pathParameters["projectId"] ?? "0";

    final Map<String, dynamic>? extra = state.extra as Map<String, dynamic>?;
    final ToDoEntity? toDo = extra?["toDo"] as ToDoEntity?;
    final String projectName = extra?["projectName"] as String? ?? "";

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "To-do Detail",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: customColor.textTitle!,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            // fall back to the project board if there's nothing to pop
            if (context.canPop()) {
              context.pop();
            } else {
              context.go("/project-detail/$projectId");
            }
          },
          icon: const Icon(Icons.arrow_back),
        ),
        actions: [
          if (toDo != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: TextButton.icon(
                onPressed: () {
                  // TODO: on edit to-do
                },
                style: TextButton.styleFrom(
                  foregroundColor: customColor.dashboardAccentText!,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  minimumSize: Size.zero,
                  padding:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(LucideIcons.penLine, size: 20),
                label: const Text(
                  "Edit",
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: toDo == null
            // opened without data (e.g. deep link / app restore)
            ? Center(
                child: Text(
                  "To-do not found",
                  style: TextStyle(
                    fontSize: 16,
                    color: customColor.dashboardTextSecondary!,
                  ),
                ),
              )
            : ProjectDetailTodoScreen(projectName: projectName, toDo: toDo),
      ),
    );
  },
);
