import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_pointer_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/widget/todo_info_modal.dart';

class TargetItem extends StatelessWidget {
  final ToDoPointerEntity toDoPointer;
  final bool isGrabbed;
  final Function(ToDoPointerEntity) onDelete;
  final Function(ToDoPointerEntity) onDrop;
  final Function(ToDoPointerEntity) onGrabbed;
  const TargetItem({
    super.key,
    required this.toDoPointer,
    required this.isGrabbed,
    required this.onDelete,
    required this.onDrop,
    required this.onGrabbed,
  });

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    // grabbed (being moved by someone): drained of color and faded
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: isGrabbed ? 0.45 : 1,
      child: ColorFiltered(
        colorFilter: ColorFilter.matrix(
          isGrabbed ? _greyscaleMatrix : _identityMatrix,
        ),
        child: _buildCard(context, customColor),
      ),
    );
  }

  Widget _buildCard(BuildContext context, AppCustomColors customColor) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      margin: EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        color: customColor.dashboardChartTrackColor!,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  LucideIcons.gripVertical,
                  color: customColor.dashboardTextSecondary!,
                  size: 20,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    toDoPointer.toDoItem.todoName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: customColor.dashboardTextPrimary!,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                useRootNavigator: true,
                isScrollControlled: true,
                useSafeArea: true,
                showDragHandle: true,
                backgroundColor: customColor.dashboardCardColor!,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                builder: (context) => Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.viewInsetsOf(context).bottom,
                  ), // stays above keyboard
                  child: ToDoInfoModal(
                    toDo: toDoPointer.toDoItem,
                    onDrop: (item) {
                      context.pop();

                      onDrop(item);
                    },
                    onDelete: (item) {
                      context.pop();

                      onDelete(item);
                    },
                    onGrabbed: onGrabbed,
                  ),
                ),
              );
            },
            style: IconButton.styleFrom(
              minimumSize: const Size(36, 36),
              padding: EdgeInsets.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            icon: Icon(
              LucideIcons.ellipsisVertical,
              color: customColor.dashboardTextSecondary!,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}

// turns every color into its grey (luminance) value
const List<double> _greyscaleMatrix = <double>[
  0.2126, 0.7152, 0.0722, 0, 0, //
  0.2126, 0.7152, 0.0722, 0, 0, //
  0.2126, 0.7152, 0.0722, 0, 0, //
  0, 0, 0, 1, 0, //
];

// leaves colors unchanged; used when not grabbed so the widget tree stays the same
const List<double> _identityMatrix = <double>[
  1, 0, 0, 0, 0, //
  0, 1, 0, 0, 0, //
  0, 0, 1, 0, 0, //
  0, 0, 0, 1, 0, //
];
