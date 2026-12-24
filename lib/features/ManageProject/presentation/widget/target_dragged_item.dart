import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_pointer_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/widget/target_item.dart';

class TargetDraggedItem extends StatelessWidget {
  final ToDoPointerEntity toDoData;
  final bool isGrabbed;
  final Function(ToDoPointerEntity) onDelete;
  final Function(ToDoPointerEntity) onGrabbed;
  final Function(ToDoPointerEntity) onDrop;
  const TargetDraggedItem({
    super.key,
    required this.toDoData,
    required this.isGrabbed,
    required this.onDelete,
    required this.onGrabbed,
    required this.onDrop,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final double cardWidth = constraints.maxWidth;

      return LongPressDraggable<ToDoPointerEntity>(
        onDragStarted: () {
          // on drag start function
          onGrabbed(toDoData);
        },
        maxSimultaneousDrags: isGrabbed ? 0 : 1,
        data: toDoData,
        feedback: _DragFeedback(
          toDoName: toDoData.toDoItem.todoName,
          width: cardWidth,
        ),
        childWhenDragging: Opacity(
          opacity: 0.35,
          child: TargetItem(
            toDoPointer: toDoData,
            isGrabbed: isGrabbed,
            onDelete: onDelete,
            onDrop: onDrop,
            onGrabbed: onGrabbed,
          ),
        ),
        child: TargetItem(
          toDoPointer: toDoData,
          isGrabbed: isGrabbed,
          onDelete: onDelete,
          onDrop: onDrop,
          onGrabbed: onGrabbed,
        ),
      );
    });
  }
}

// card shown under the finger while dragging
class _DragFeedback extends StatelessWidget {
  final String toDoName;
  final double width;
  const _DragFeedback({required this.toDoName, required this.width});

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;
    final Color accent = customColor.dashboardAccent!;

    return Transform.rotate(
      angle: -0.05,
      child: Material(
        type: MaterialType.transparency,
        child: Container(
          width: width,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
          decoration: BoxDecoration(
            color: Color.alphaBlend(
              accent.withValues(alpha: 0.22),
              customColor.dashboardCardColor!,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: accent, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                LucideIcons.gripVertical,
                color: accent,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  toDoName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: customColor.dashboardTextPrimary!,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
