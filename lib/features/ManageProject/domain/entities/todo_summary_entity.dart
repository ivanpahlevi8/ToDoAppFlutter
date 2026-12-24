import 'package:freezed_annotation/freezed_annotation.dart';

part 'todo_summary_entity.freezed.dart';

@freezed
class ToDoSummary with _$ToDoSummary {
  factory ToDoSummary({
    required int numToDo,
    required int toDoOnCreated,
    required int toDoOnGoing,
    required int toDoOnFinished,
  }) = _ToDoSummary;
}
