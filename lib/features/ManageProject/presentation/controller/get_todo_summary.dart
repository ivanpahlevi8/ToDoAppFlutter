import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:to_do_app_flutter/core/services/service_locator.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/todo_summary_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/usecase/manage_project_usecase.dart';

part 'get_todo_summary.g.dart';

@riverpod
class GetToDoSummary extends _$GetToDoSummary {
  @override
  FutureOr<ToDoSummary?> build() {
    return null;
  }

  Future<void> getToDoSummary({required int projectId}) async {
    state = AsyncValue.loading();

    await Future.delayed(Duration(milliseconds: 500));

    final dataResponse = await sl<ManageProjectUsecase>()
        .getToDoProject(projectId: projectId)
        .run();

    // check data response
    dataResponse.fold((exception) {
      state = AsyncValue.error(exception.error!, exception.stackTrace!);
    }, (data) {
      // get all to do
      final allToDoProject = data;

      // get each data
      final int numToDo = allToDoProject.length;
      final int numToDoDone = allToDoProject
          .where((toDo) => toDo.toDoState == "FINISHED_TO_DO")
          .length;
      final int numToDOCreated = allToDoProject
          .where((todo) => todo.toDoState == "CREATED_TO_DO")
          .length;
      final int numToDoProgressed = allToDoProject
          .where((todo) => todo.toDoState == "PROCESSED_TO_DO")
          .length;

      state = AsyncValue.data(
        ToDoSummary(
            numToDo: numToDo,
            toDoOnCreated: numToDOCreated,
            toDoOnGoing: numToDoProgressed,
            toDoOnFinished: numToDoDone),
      );
    });
  }
}
