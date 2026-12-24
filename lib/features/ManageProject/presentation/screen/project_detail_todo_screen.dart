import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/core/models/user_model.dart';
import 'package:to_do_app_flutter/core/widget/app_shimmer.dart';
import 'package:to_do_app_flutter/core/widget/avatar_color.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/project_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_pointer_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/get_leader_detail_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/project_detail_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/todo_stream_proider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/update_project_team_provider.dart';

class ProjectDetailTodoScreen extends ConsumerStatefulWidget {
  final String projectName;
  final ToDoEntity toDo;
  const ProjectDetailTodoScreen({
    super.key,
    required this.projectName,
    required this.toDo,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ProjectDetailTodoScreenState();
}

class _ProjectDetailTodoScreenState
    extends ConsumerState<ProjectDetailTodoScreen> {
  // starts from the to-do's current state, changes when the user picks another
  late String activeState = widget.toDo.toDoState;

  @override
  void initState() {
    // init state for detail data
    Future.microtask(() {
      ref
          .read(getLeaderDetailProviderProvider.notifier)
          .getLeaderDetail(userId: widget.toDo.toDoCreatedById);

      ref
          .read(projectDetailProviderProvider.notifier)
          .getProjectDetail(projectId: widget.toDo.projectId);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    // watch for user detail and project detail
    final userDetailProvider = ref.watch(getLeaderDetailProviderProvider);
    final projectDetailProvider = ref.watch(projectDetailProviderProvider);

    // runs _onLeave when this page is popped: the app bar back arrow in
    // manage_project_route (context.pop), system back, or iOS swipe back
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (!didPop) return;
        _onLeave();
      },
      child: _buildContent(
        context,
        customColor,
        userDetailProvider,
        projectDetailProvider,
      ),
    );
  }

  /// Called once, right after this page is popped.
  void _onLeave() {
    // called when todo detail is pop
    ToDoPointerEntity toDoPointerEntity = ToDoPointerEntity(
        toDoPointerState: "DROPPEPD",
        targetToDoState: activeState,
        toDoItem: widget.toDo);

    ref
        .read(toDoNotifier.notifier)
        .handleUpdateSocket(toDoPointerEntity: toDoPointerEntity);
  }

  Widget _buildContent(
    BuildContext context,
    AppCustomColors customColor,
    AsyncValue<UserModel?> userDetailProvider,
    AsyncValue<ProjectEntity?> projectDetailProvider,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                LucideIcons.folder,
                size: 18,
                color: customColor.dashboardAccentText!,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(width: 8),
              Text(
                widget.projectName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: customColor.dashboardAccentText!,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            widget.toDo.todoName,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: customColor.dashboardTextPrimary!,
            ),
          ),
          SizedBox(height: 14),
          Text(
            "Status",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: customColor.dashboardTextSecondary!,
            ),
          ),
          SizedBox(height: 6),
          Container(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(16)),
              border: Border.all(
                color: customColor.dashboardDividerColor!,
                width: 1.2,
              ),
              color: customColor.dashboardCardColor!,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: _indicatorToDo(
                    "To do",
                    customColor,
                    activeState == "CREATED_TO_DO",
                    () => setState(() {
                      activeState = "CREATED_TO_DO";

                      ToDoPointerEntity toDoPointerEntity = ToDoPointerEntity(
                          toDoPointerState: "DROPPEPD",
                          targetToDoState: activeState,
                          toDoItem: widget.toDo);

                      ref
                          .read(updateProjectTeamProviderProvider.notifier)
                          .updateProjectTeam(toDo: toDoPointerEntity);

                      // call future function to set entity to be grabbed again
                      Future.delayed(Duration(milliseconds: 1000), () {
                        // create todo pointer
                        ToDoPointerEntity toDoGrabbed = ToDoPointerEntity(
                            toDoPointerState: "GRABBED",
                            targetToDoState: activeState,
                            toDoItem: widget.toDo);

                        ref
                            .read(toDoNotifier.notifier)
                            .handleOnGrabbed(toDoGrabbed);
                      });
                    }),
                  ),
                ),
                Expanded(
                  child: _indicatorToDo(
                    "In progress",
                    customColor,
                    activeState == "PROCESSED_TO_DO",
                    () => setState(() {
                      activeState = "PROCESSED_TO_DO";

                      ToDoPointerEntity toDoPointerEntity = ToDoPointerEntity(
                          toDoPointerState: "DROPPEPD",
                          targetToDoState: activeState,
                          toDoItem: widget.toDo);

                      ref
                          .read(updateProjectTeamProviderProvider.notifier)
                          .updateProjectTeam(toDo: toDoPointerEntity);
                    }),
                  ),
                ),
                Expanded(
                  child: _indicatorToDo(
                    "Done",
                    customColor,
                    activeState == "FINISHED_TO_DO",
                    () => setState(() {
                      activeState = "FINISHED_TO_DO";

                      ToDoPointerEntity toDoPointerEntity = ToDoPointerEntity(
                          toDoPointerState: "DROPPEPD",
                          targetToDoState: activeState,
                          toDoItem: widget.toDo);

                      ref
                          .read(updateProjectTeamProviderProvider.notifier)
                          .updateProjectTeam(toDo: toDoPointerEntity);
                    }),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 14),
          Text(
            "Description",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: customColor.dashboardTextSecondary!,
            ),
          ),
          SizedBox(height: 6),
          Text(
            widget.toDo.toDoDescription,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: customColor.dashboardTextPrimary!,
            ),
            textAlign: TextAlign.justify,
          ),
          SizedBox(height: 14),
          Text(
            "Details",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: customColor.dashboardTextSecondary!,
            ),
          ),
          SizedBox(height: 6),
          Container(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(16)),
              border: Border.all(
                color: customColor.dashboardDividerColor!,
                width: 1.2,
              ),
              color: customColor.dashboardCardColor!,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // project detail
                projectDetailProvider.when(
                  data: (data) {
                    if (data == null) {
                      return AppShimmer(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  ShimmerBone(height: 30, width: 30),
                                  SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ShimmerBone(height: 20, width: 120),
                                        SizedBox(height: 6),
                                        ShimmerBone(height: 22, width: 190),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ShimmerBone(height: 20, width: 20),
                          ],
                        ),
                      );
                    }

                    return Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                padding: EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: customColor.dashboardChartTrackColor!,
                                ),
                                child: Icon(
                                  LucideIcons.folder,
                                  size: 16,
                                  fontWeight: FontWeight.w700,
                                  color: customColor.dashboardTextSecondary!,
                                ),
                              ),
                              SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Project",
                                      style: TextStyle(
                                        color:
                                            customColor.dashboardTextSecondary!,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      data.projectName,
                                      style: TextStyle(
                                        color:
                                            customColor.dashboardTextPrimary!,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          style: IconButton.styleFrom(
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            padding: EdgeInsets.all(6),
                          ),
                          onPressed: () {},
                          icon: Icon(
                            Icons.arrow_forward_ios,
                            color: customColor.dashboardTextPrimary!,
                            size: 18,
                          ),
                        ),
                      ],
                    );
                  },
                  error: ((error, stackTrace) {
                    return Text(
                      "${error.toString()}, ${stackTrace.toString()}",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: customColor.errorColor!,
                      ),
                    );
                  }),
                  loading: () {
                    return AppShimmer(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ShimmerBone(height: 30, width: 30),
                                SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ShimmerBone(height: 20, width: 120),
                                      SizedBox(height: 6),
                                      ShimmerBone(height: 22, width: 190),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ShimmerBone(height: 20, width: 20),
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(height: 8),
                Divider(
                  height: 12,
                  thickness: 1.5,
                  color: customColor.dashboardDividerColor!,
                ),
                SizedBox(height: 12),
                // todo owner detail
                userDetailProvider.when(
                  data: (dataUser) {
                    if (dataUser == null) {
                      AppShimmer(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  ShimmerBone(height: 30, width: 30),
                                  SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ShimmerBone(height: 20, width: 120),
                                        SizedBox(height: 6),
                                        ShimmerBone(height: 22, width: 190),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ShimmerBone(height: 20, width: 20),
                          ],
                        ),
                      );
                    }

                    return Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              TeamAvatar(
                                id: dataUser!.userId,
                                name:
                                    "${dataUser.firstName} ${dataUser.lastName}",
                                size: 35,
                              ),
                              SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Created by",
                                      style: TextStyle(
                                        color:
                                            customColor.dashboardTextSecondary!,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "${dataUser.firstName} ${dataUser.lastName}",
                                      style: TextStyle(
                                        color:
                                            customColor.dashboardTextPrimary!,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          style: IconButton.styleFrom(
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            padding: EdgeInsets.all(6),
                          ),
                          onPressed: () {},
                          icon: Icon(
                            Icons.arrow_forward_ios,
                            color: customColor.dashboardTextPrimary!,
                            size: 18,
                          ),
                        ),
                      ],
                    );
                  },
                  error: ((error, stackTrace) {
                    return Text(
                      "${error.toString()}, ${stackTrace.toString()}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: customColor.errorColor!,
                      ),
                    );
                  }),
                  loading: () {
                    return AppShimmer(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ShimmerBone(height: 30, width: 30),
                                SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ShimmerBone(height: 20, width: 120),
                                      SizedBox(height: 6),
                                      ShimmerBone(height: 22, width: 190),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ShimmerBone(height: 20, width: 20),
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(height: 8),
                Divider(
                  height: 12,
                  thickness: 1.5,
                  color: customColor.dashboardDividerColor!,
                ),
                SizedBox(height: 12),
                // to do datetime
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: customColor.dashboardChartTrackColor!,
                            ),
                            child: Icon(
                              LucideIcons.calendar,
                              size: 16,
                              fontWeight: FontWeight.w700,
                              color: customColor.dashboardTextSecondary!,
                            ),
                          ),
                          SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Created",
                                  style: TextStyle(
                                    color: customColor.dashboardTextSecondary!,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  _formatDate(widget.toDo.toDoCreatedAt),
                                  style: TextStyle(
                                    color: customColor.dashboardTextPrimary!,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      style: IconButton.styleFrom(
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        padding: EdgeInsets.all(6),
                      ),
                      onPressed: () {},
                      icon: Icon(
                        Icons.arrow_forward_ios,
                        color: customColor.dashboardTextPrimary!,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// indicator item
Widget _indicatorToDo(
  String name,
  AppCustomColors customColors,
  bool isActive,
  VoidCallback onTap,
) {
  Color? selectedColor;

  switch (name) {
    case "To do":
      selectedColor = customColors.dashboardStatusToDo!;
      break;
    case "In progress":
      selectedColor = customColors.dashboardStatusInProgress!;
      break;
    default:
      selectedColor = customColors.dashboardStatusDone!;
      break;
  }

  return Material(
    type: MaterialType.transparency,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      splashColor: selectedColor.withValues(alpha: 0.18),
      highlightColor: selectedColor.withValues(alpha: 0.10),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14),
        decoration: isActive
            ? BoxDecoration(
                border: Border.all(color: selectedColor),
                color: selectedColor.withOpacity(0.22),
                borderRadius: BorderRadius.all(Radius.circular(16)),
              )
            : null,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 12,
              width: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selectedColor,
              ),
            ),
            SizedBox(width: 6),
            Text(
              name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isActive ? FontWeight.w800 : FontWeight.w500,
                color: isActive
                    ? customColors.dashboardTextPrimary!
                    : customColors.dashboardTextSecondary!,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// "2026-12-22T10:20:00" -> "22 December 2026".
/// Falls back to the raw text if the string isn't a valid date.
String _formatDate(String isoDate) {
  final DateTime? date = DateTime.tryParse(isoDate);
  if (date == null) return isoDate;
  return DateFormat('d MMMM yyyy').format(date.toLocal());
}
