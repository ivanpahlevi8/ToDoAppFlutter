import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_pointer_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/project_detail_provider.dart';

class ToDoInfoModal extends ConsumerWidget {
  final ToDoEntity toDo;
  final Function(ToDoPointerEntity) onDrop;
  final Function(ToDoPointerEntity) onDelete;
  final Function(ToDoPointerEntity) onGrabbed;
  const ToDoInfoModal({
    super.key,
    required this.toDo,
    required this.onDrop,
    required this.onDelete,
    required this.onGrabbed,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              toDo.todoName,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: customColor.dashboardTextPrimary!,
              ),
            ),
            SizedBox(height: 4),
            Text(
              "In To Do",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: customColor.dashboardTextSecondary!,
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Move to",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: customColor.dashboardTextSecondary!,
              ),
            ),
            SizedBox(height: 4),
            Container(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              decoration: BoxDecoration(
                border: Border.all(
                  color: customColor.dashboardStrongBorderColor!,
                  width: 1.2,
                ),
                borderRadius: BorderRadius.all(Radius.circular(16)),
                color: customColor.dashboardBackgroundColor!,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _stateSelection(
                    "To do",
                    customColor.dashboardStatusToDo!,
                    toDo.toDoState == "CREATED_TO_DO",
                    customColor,
                    () {
                      ToDoPointerEntity toDoPointer = ToDoPointerEntity(
                          toDoPointerState: "DROPPEPD",
                          targetToDoState: "CREATED_TO_DO",
                          toDoItem: toDo);

                      // update on db
                      onDrop(toDoPointer);
                    },
                  ),
                  SizedBox(height: 6),
                  _stateSelection(
                    "In progress",
                    customColor.dashboardStatusInProgress!,
                    toDo.toDoState == "PROCESSED_TO_DO",
                    customColor,
                    () {
                      ToDoPointerEntity toDoPointer = ToDoPointerEntity(
                          toDoPointerState: "DROPPEPD",
                          targetToDoState: "PROCESSED_TO_DO",
                          toDoItem: toDo);

                      // update on db
                      onDrop(toDoPointer);
                    },
                  ),
                  SizedBox(height: 6),
                  _stateSelection(
                    "Done",
                    customColor.dashboardStatusDone!,
                    toDo.toDoState == "FINISHED_TO_DO",
                    customColor,
                    () {
                      ToDoPointerEntity toDoPointer = ToDoPointerEntity(
                          toDoPointerState: "DROPPEPD",
                          targetToDoState: "FINISHED_TO_DO",
                          toDoItem: toDo);

                      // update on db
                      onDrop(toDoPointer);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: TextButton(
                      style: TextButton.styleFrom(
                          side: BorderSide(
                            color: customColor.dashboardStrongBorderColor!,
                            width: 1.2,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          padding: EdgeInsets.symmetric(
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadiusGeometry.all(Radius.circular(16)),
                          )),
                      onPressed: () {
                        // on detail to-do
                        final String projectName = ref
                                .read(projectDetailProviderProvider)
                                .value
                                ?.projectName ??
                            "";

                        // grab the router before closing the sheet,
                        // the sheet's context is gone after pop
                        final GoRouter router = GoRouter.of(context);
                        Navigator.of(context).pop();

                        router.push(
                          "/project-detail/${toDo.projectId}/todo/${toDo.toDoId}",
                          extra: {
                            "projectName": projectName,
                            "toDo": toDo,
                          },
                        );

                        // send the socket to hold this data
                        ToDoPointerEntity toDoPointerEntity = ToDoPointerEntity(
                          toDoPointerState: "",
                          targetToDoState: "",
                          toDoItem: toDo,
                        );

                        onGrabbed(toDoPointerEntity);
                      },
                      child: Text(
                        "Open to-do",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: customColor.dashboardTextPrimary!,
                        ),
                      )),
                ),
                SizedBox(
                  width: 12,
                ),
                Expanded(
                  child: TextButton(
                      style: TextButton.styleFrom(
                          side: BorderSide(
                            color: customColor.dashboardDangerBorder!,
                            width: 1.2,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          padding: EdgeInsets.symmetric(
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadiusGeometry.all(Radius.circular(16)),
                          )),
                      onPressed: () {
                        // on delete to do
                        ToDoPointerEntity toDoPointer = ToDoPointerEntity(
                            toDoPointerState: "DELETED",
                            targetToDoState: toDo.toDoState,
                            toDoItem: toDo);

                        onDelete(toDoPointer);
                      },
                      child: Text(
                        "Delete",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: customColor.dashboardDanger!,
                        ),
                      )),
                )
              ],
            ),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}

Widget _stateSelection(
  String name,
  Color inputColor,
  bool isCurrent,
  AppCustomColors customColor,
  Function onTap,
) {
  return Material(
    type: MaterialType.transparency,
    child: InkWell(
      onTap: () {
        onTap();
      },
      borderRadius: BorderRadius.circular(10),
      splashColor: customColor.dashboardAccent!.withValues(alpha: 0.18),
      highlightColor: customColor.dashboardAccentPressed!,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: inputColor,
                    ),
                  ),
                  SizedBox(width: 6),
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: customColor.dashboardTextSecondary!,
                    ),
                  ),
                ],
              ),
              if (isCurrent)
                Text(
                  "Current",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: customColor.dashboardTextSecondary!,
                  ),
                ),
            ],
          ),
          SizedBox(height: 4),
          Divider(
            height: 12,
            thickness: 1.5,
            color: customColor.dashboardDividerColor!,
          ),
        ],
      ),
    ),
  );
}
