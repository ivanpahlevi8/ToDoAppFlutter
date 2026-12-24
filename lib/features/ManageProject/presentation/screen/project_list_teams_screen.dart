import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/project_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/async_ui.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/create_project_team_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/delete_project_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/get_project_team_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/widget/project_item_widget.dart';

class ProjectListTeamsScreen extends ConsumerStatefulWidget {
  final int teamId;
  const ProjectListTeamsScreen({super.key, required this.teamId});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ProjectListTeamsScreenState();
}

class _ProjectListTeamsScreenState
    extends ConsumerState<ProjectListTeamsScreen> {
  @override
  void initState() {
    // init state to get all project within team
    Future.microtask(() {
      ref
          .read(getProjectTeamProviderProvider.notifier)
          .getAllProjectByTeam(teamId: widget.teamId);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // watch get project team provider
    final getProjectTeamProvider = ref.watch(getProjectTeamProviderProvider);

    // listen to create project provider
    ref.listen<AsyncValue<String?>>(createProjectTeamProviderProvider,
        (prev, next) {
      next.onCreateProject(context, ref, widget.teamId);
    });

    // listen to delete project provider
    ref.listen<AsyncValue<String?>>(deleteProjectProviderProvider,
        (prev, next) {
      next.onDeleteProject(context, ref, widget.teamId);
    });

    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    return getProjectTeamProvider.when(
      data: (data) {
        if (data == null) {
          // show circular loading
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        final int allCount = data.length;
        final int newCount = data
            .where(
                (project) => project.projectStatus.toUpperCase() == "CREATED")
            .length;

        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          _selectorFilter("All", allCount, true, customColor),
                          SizedBox(
                            width: 8,
                          ),
                          _selectorFilter("New", newCount, false, customColor),
                          SizedBox(
                            width: 8,
                          ),
                          _selectorFilter(
                              "In Progress", newCount, false, customColor),
                          SizedBox(
                            width: 8,
                          ),
                          _selectorFilter("Done", newCount, false, customColor),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 6,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  // get single data
                  ProjectEntity getProject = data[index];

                  // return component
                  return ProjectItemWIdget(projectEntity: getProject);
                },
              ),
            ),
          ],
        );
      },
      error: (error, stackTrace) {
        return Center(
          child: Text("${error.toString()}, ${stackTrace.toString()}"),
        );
      },
      loading: () {
        // return loading view
        return Center(
          child: CircularProgressIndicator(),
        );
      },
    );
  }

  Widget _selectorFilter(
      String name, int number, bool isSelected, AppCustomColors customColor) {
    return TextButton(
        style: TextButton.styleFrom(
          backgroundColor: isSelected ? customColor.dashboardAccent! : null,
          side: isSelected
              ? null
              : BorderSide(
                  color: customColor.dashboardStrongBorderColor!,
                  width: 1.2,
                ),
          minimumSize: Size.zero,
          padding: EdgeInsets.symmetric(vertical: 6, horizontal: 20),
        ),
        onPressed: () {},
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              name,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                color: isSelected
                    ? Colors.black
                    : customColor.dashboardTextPrimary,
              ),
            ),
            SizedBox(
              width: 4,
            ),
            Text(
              number.toString(),
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                color: isSelected
                    ? Colors.black
                    : customColor.dashboardTextPrimary,
              ),
            )
          ],
        ));
  }
}
