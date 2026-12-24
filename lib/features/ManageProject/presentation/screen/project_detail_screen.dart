import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do_app_flutter/core/services/service_locator.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/core/widget/app_shimmer.dart';
import 'package:to_do_app_flutter/core/widget/avatar_color.dart';
import 'package:to_do_app_flutter/core/widget/dashed_border_container.dart';
import 'package:to_do_app_flutter/features/Dashboard/presentation/widget/stat_bar_widget.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/project_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_pointer_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/async_ui.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/create_todo_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/delete_todo_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/get_leader_detail_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/get_todo_project_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/get_todo_summary.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/project_detail_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/todo_stream_proider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/update_project_team_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/widget/drop_area_widget.dart';

class ProjectDetailScreen extends ConsumerStatefulWidget {
  final int projectId;
  const ProjectDetailScreen({super.key, required this.projectId});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends ConsumerState<ProjectDetailScreen> {
  // create state for show more detail
  bool showMoreDetail = false;

  // create state for acitve state
  int activeState = -1; // 0 todo, 1 progress, 2 done, -1 initial state

  @override
  void initState() {
    // init project detail
    Future.microtask(() {
      ref
          .read(projectDetailProviderProvider.notifier)
          .getProjectDetail(projectId: widget.projectId);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    // watch project detail
    final projectDetailProvider = ref.watch(projectDetailProviderProvider);

    // listen project detail
    ref.listen<AsyncValue<ProjectEntity?>>(projectDetailProviderProvider, (
      previous,
      next,
    ) {
      next.onInitProjectDetail(context, ref);
    });

    // watch socket
    final toDoSocketProvider = ref.watch(toDoNotifier);

    // wathc to do project
    final toDoProject = ref.watch(getToDoProjectProviderProvider);

    // listen to delete to do provider
    ref.listen<AsyncValue<ToDoPointerEntity?>>(deleteToDoProviderProvider, (
      previous,
      next,
    ) {
      next.onDeleteToDo(context, ref);
    });

    // listen to update to do provider
    ref.listen<AsyncValue<ToDoPointerEntity?>>(
      updateProjectTeamProviderProvider,
      (previous, next) {
        next.onUpdateToDo(context, ref, widget.projectId);
      },
    );

    // listen to create to-do provider
    ref.listen<AsyncValue<ToDoEntity?>>(createToDoProviderProvider, (
      previous,
      next,
    ) {
      next.onCreateToDo(context, ref);
    });

    // watch for get to do project
    final getToDoProjectProvider = ref.watch(getToDoSummaryProvider);

    // watch get leader detail
    final getLeaderDetail = ref.watch(getLeaderDetailProviderProvider);

    // get login user
    final getLoginUserId = sl<SharedPreferences>().getString("user_id") ?? "";

    return projectDetailProvider.when(
      data: (data) {
        if (data == null) {
          return _projectDetailShimmer(context);
        }

        // show data
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // project title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.projectName,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: customColor.dashboardTextPrimary!,
                      ),
                    ),
                    SizedBox(height: 6),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 4,
                              horizontal: 12,
                            ),
                            decoration: BoxDecoration(
                              color: customColor.dashboardChipNeutralBg!,
                              borderRadius: BorderRadius.all(
                                Radius.circular(16),
                              ),
                            ),
                            child: Text(
                              data.projectStatus,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: customColor.dashboardChipNeutralText!,
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            "Created ${_formatDate(data.createdAt)}",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: customColor.dashboardTextSecondary!,
                            ),
                          ),
                          SizedBox(width: 10),
                          getLeaderDetail.when(
                            data: (data) {
                              if (data == null) {
                                return AppShimmer(child: _leaderBones());
                              }

                              return Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  TeamAvatar(
                                    id: data.userId,
                                    name: "${data.firstName} ${data.lastName}",
                                    size: 27,
                                    circle: true,
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    "Led by",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color:
                                          customColor.dashboardTextSecondary!,
                                    ),
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    getLoginUserId == data.userId
                                        ? "you"
                                        : data.userName,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w900,
                                      color: customColor.dashboardTextPrimary!,
                                    ),
                                  ),
                                ],
                              );
                            },
                            error: (error, stackTrace) {
                              return Text(
                                "${error.toString()} ${stackTrace.toString()}",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: customColor.errorColor!,
                                ),
                              );
                            },
                            loading: () {
                              return AppShimmer(child: _leaderBones());
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Text(
                      data.projectDescription,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: customColor.dashboardTextPrimary!,
                      ),
                      maxLines: 3,
                      textAlign: TextAlign.justify,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    getToDoProjectProvider.when(data: (data) {
                      if (data == null) {
                        return AppShimmer(child: _toDoSummaryBones());
                      }

                      return Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: _toDoPercentageSection(data.numToDo,
                                    data.toDoOnFinished, customColor),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              _toDoStateIndicator(
                                  "To do",
                                  data.toDoOnCreated,
                                  customColor.dashboardStatusToDo!,
                                  activeState == 0,
                                  customColor),
                              _toDoStateIndicator(
                                  "In progress",
                                  data.toDoOnGoing,
                                  customColor.dashboardStatusInProgress!,
                                  activeState == 1,
                                  customColor),
                              _toDoStateIndicator(
                                  "Done",
                                  data.toDoOnFinished,
                                  customColor.dashboardStatusDone!,
                                  activeState == 2,
                                  customColor),
                            ],
                          )
                        ],
                      );
                    }, error: ((error, stackTrace) {
                      return Text(
                        "${error.toString()}, ${stackTrace.toString()}",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: customColor.errorColor!,
                        ),
                      );
                    }), loading: () {
                      return AppShimmer(child: _toDoSummaryBones());
                    })
                  ],
                ),
              ),
              SizedBox(height: 12),
              Expanded(
                child: toDoProject.when(
                  data: (data) {
                    if (data != null) {
                      return DropAreaWidget(
                        onCreatedItem: toDoSocketProvider!.data.createdToDo,
                        onGoingItem: toDoSocketProvider.data.onGoingToDo,
                        onFinishedItem: toDoSocketProvider.data.doneToDO,
                        grabbedItem: toDoSocketProvider.data.grabbed,
                        grabbedToDo: toDoSocketProvider.data.grabbed,
                        onDelete: (toDoPointer) {
                          // delete on db
                          ref
                              .read(deleteToDoProviderProvider.notifier)
                              .deleteToDoProject(toDoPointer: toDoPointer);
                        },
                        onDropped: (toDoPointer) {
                          // update to do
                          ref
                              .read(updateProjectTeamProviderProvider.notifier)
                              .updateProjectTeam(toDo: toDoPointer);

                          // set active state to default
                          activeState = -1;
                        },
                        onGrabbbed: (toDoPointer) {
                          // grabbed
                          ref
                              .read(toDoNotifier.notifier)
                              .handleOnGrabbed(toDoPointer);
                        },
                        onHover: (name) {
                          switch (name) {
                            case "CREATED_TO_DO":
                              setState(() {
                                activeState = 0;
                              });
                              break;
                            case "PROCESSED_TO_DO":
                              setState(() {
                                activeState = 1;
                              });
                              break;
                            case "FINISHED_TO_DO":
                              setState(() {
                                activeState = 2;
                              });
                              break;
                          }
                        },
                      );
                    }

                    return _toDoBoardShimmer(context);
                  },
                  error: (error, stackTrace) {
                    return Center(
                      child: Text(
                        "${error.toString()}, ${stackTrace.toString()}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: customColor.errorColor!,
                        ),
                      ),
                    );
                  },
                  loading: () {
                    return _toDoBoardShimmer(context);
                  },
                ),
              ),
            ],
          ),
        );
      },
      error: (error, stackTrace) {
        // show error message
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Error Happen : ${error.toString()}, ${stackTrace.toString()}",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: customColor.errorColor!,
              ),
            ),
          ],
        );
      },
      loading: () {
        return _projectDetailShimmer(context);
      },
    );
  }
}

Widget _toDoPercentageSection(
    int numToDo, int numToDoDone, AppCustomColors customColor) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // header
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "To-dos",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: customColor.dashboardTextSecondary!,
            ),
          ),
          Text(
            "$numToDoDone of $numToDo done",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: customColor.dashboardTextSecondary!,
            ),
          )
        ],
      ),
      SizedBox(
        height: 6,
      ),
      StatBarRow(
        item: StatBarData("", numToDoDone, needsAction: false),
        color: customColor.dashboardChartTrackColor!,
        fill: customColor.dashboardConnected!,
        fraction: numToDo == 0 ? 0 : numToDoDone / numToDo,
      ),
    ],
  );
}

// to do state indicator
Widget _toDoStateIndicator(String name, int number, Color colorIndicator,
    bool isSelected, AppCustomColors customColors) {
  const double radius = 10;
  const EdgeInsets padding = EdgeInsets.symmetric(horizontal: 12, vertical: 8);

  final Widget content = Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 8,
        height: 8,
        decoration:
            BoxDecoration(color: colorIndicator, shape: BoxShape.circle),
      ),
      const SizedBox(width: 8),
      Text(
        name,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: isSelected
              ? customColors.dashboardAccent!
              : customColors.dashboardTextSecondary!,
        ),
      ),
      const SizedBox(width: 8),
      Text(
        number.toString(),
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: customColors.dashboardChipNeutralText!,
        ),
      )
    ],
  );

  if (isSelected) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: customColors.dashboardAccent!, width: 1.2),
        color: customColors.dashboardAccentPressed!,
      ),
      child: content,
    );
  }

  return DashedBorderContainer(
    color: customColors.dashboardStrongBorderColor!,
    radius: radius,
    padding: padding,
    child: content,
  );
}

// skeleton for the whole page while the project detail loads
Widget _projectDetailShimmer(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: AppShimmer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // title
                const ShimmerBone(width: 200, height: 28),
                const SizedBox(height: 8),
                // status, created, led by
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  child: Row(
                    children: [
                      const ShimmerBone(width: 80, height: 26, radius: 16),
                      const SizedBox(width: 10),
                      const ShimmerBone(width: 120, height: 16),
                      const SizedBox(width: 10),
                      _leaderBones(),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                // description
                const ShimmerBone(width: double.infinity, height: 14),
                const SizedBox(height: 6),
                const ShimmerBone(width: double.infinity, height: 14),
                const SizedBox(height: 6),
                const ShimmerBone(width: 180, height: 14),
                const SizedBox(height: 10),
                _toDoSummaryBones(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(child: _toDoBoardShimmer(context)),
      ],
    ),
  );
}

// avatar + "Led by name"
Widget _leaderBones() {
  return const Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      ShimmerBone(width: 27, height: 27, circle: true),
      SizedBox(width: 6),
      ShimmerBone(width: 90, height: 16),
    ],
  );
}

// progress bar + the three state chips
Widget _toDoSummaryBones() {
  return const Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          ShimmerBone(width: 60, height: 16),
          Spacer(),
          ShimmerBone(width: 90, height: 16),
        ],
      ),
      SizedBox(height: 8),
      ShimmerBone(width: double.infinity, height: 10, radius: 5),
      SizedBox(height: 12),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          ShimmerBone(width: 90, height: 34, radius: 10),
          ShimmerBone(width: 110, height: 34, radius: 10),
          ShimmerBone(width: 80, height: 34, radius: 10),
        ],
      ),
    ],
  );
}

// kanban columns with placeholder cards, same size as DropAreaItem
Widget _toDoBoardShimmer(BuildContext context) {
  final customColor = Theme.of(context).extension<AppCustomColors>()!;
  final double columnWidth = MediaQuery.sizeOf(context).width / 2 + 100;

  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    physics: const NeverScrollableScrollPhysics(),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: List.generate(
        2,
        (_) => Container(
          width: columnWidth,
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
          decoration: BoxDecoration(
            color: customColor.dashboardCardColor!,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: customColor.dashboardDividerColor!,
              width: 1.2,
            ),
          ),
          child: AppShimmer(
            child: Column(
              children: [
                const Row(
                  children: [
                    ShimmerBone(width: 15, height: 15, circle: true),
                    SizedBox(width: 8),
                    ShimmerBone(width: 90, height: 18),
                    Spacer(),
                    ShimmerBone(width: 36, height: 36, circle: true),
                  ],
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 3,
                    itemBuilder: (context, index) => const Padding(
                      padding: EdgeInsets.only(bottom: 14),
                      child: ShimmerBone(
                        width: double.infinity,
                        height: 48,
                        radius: 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

/// "2026-12-09T10:20:00" -> "9 Dec 2026".
/// Falls back to the raw text if the string isn't a valid date.
String _formatDate(String isoDate) {
  final DateTime? date = DateTime.tryParse(isoDate);
  if (date == null) return isoDate;
  return DateFormat('d MMM yyyy').format(date.toLocal());
}
