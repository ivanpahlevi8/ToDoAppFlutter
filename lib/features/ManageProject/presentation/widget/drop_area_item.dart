import 'package:flutter/material.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_pointer_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/widget/target_dragged_item.dart';

class DropAreaItem extends StatelessWidget {
  final Color inputColor;
  final String titleColumn;
  final List<ToDoPointerEntity> dataList;
  final List<int> grabbedToDo;
  final String areaStateName;
  final Function(String) onHover;
  final Function(ToDoPointerEntity) onDelete;
  final Function(ToDoPointerEntity) onDropped;
  final Function(ToDoPointerEntity) onGrabbed;
  const DropAreaItem({
    super.key,
    required this.inputColor,
    required this.titleColumn,
    required this.dataList,
    required this.grabbedToDo,
    required this.areaStateName,
    required this.onHover,
    required this.onDelete,
    required this.onDropped,
    required this.onGrabbed,
  });

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    return DragTarget<ToDoPointerEntity>(onWillAcceptWithDetails: (details) {
      onHover(areaStateName);
      return true;
    }, onAcceptWithDetails: (data) {
      // on accept function, get data
      final getData = data.data;

      // create new to do entity data
      ToDoPointerEntity toDoPointer = ToDoPointerEntity(
          toDoPointerState: "DROPPEPD",
          targetToDoState: areaStateName,
          toDoItem: getData.toDoItem);

      // on drop
      onDropped(toDoPointer);
    }, builder: (context, candidateItems, rejectedItems) {
      final bool isHovering = candidateItems.isNotEmpty;

      // return a column container
      return AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: MediaQuery.sizeOf(context).width / 2 + 100,
        padding: EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 12,
        ),
        margin: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        decoration: BoxDecoration(
          color: isHovering
              ? Color.alphaBlend(
                  customColor.dashboardAccent!.withValues(alpha: 0.06),
                  customColor.dashboardCardColor!)
              : customColor.dashboardCardColor!,
          borderRadius: BorderRadius.all(
            Radius.circular(18),
          ),
          border: Border.all(
            color: isHovering
                ? customColor.dashboardAccent!
                : customColor.dashboardDividerColor!,
            width: isHovering ? 2 : 1.2,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 15,
                      height: 15,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: inputColor,
                      ),
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Text(
                      titleColumn,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: customColor.dashboardTextPrimary!,
                      ),
                    )
                  ],
                ),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: customColor.dashboardChipNeutralBg!,
                  ),
                  child: Text(
                    dataList.length.toString(),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: customColor.dashboardChipNeutralText!,
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 12,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: dataList.length,
                itemBuilder: (context, index) {
                  // get single data
                  final getData = dataList[index];

                  // check if its grabbed
                  bool isGrabbed =
                      grabbedToDo.contains(getData.toDoItem.toDoId);

                  // show data
                  return TargetDraggedItem(
                    toDoData: getData,
                    isGrabbed: isGrabbed,
                    onDelete: onDelete,
                    onGrabbed: onGrabbed,
                    onDrop: onDropped,
                  );
                },
              ),
            )
          ],
        ),
      );
    });
  }
}
