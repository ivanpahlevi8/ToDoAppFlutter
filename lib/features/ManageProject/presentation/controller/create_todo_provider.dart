import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:to_do_app_flutter/core/services/service_locator.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/usecase/manage_project_usecase.dart';

part 'create_todo_provider.g.dart';

@riverpod
class CreateToDoProvider extends _$CreateToDoProvider {
  @override
  FutureOr<ToDoEntity?> build() {
    return null;
  }

  // function to create to do
  Future<void> createToDo({required ToDoEntity toDoEntity}) async {
    state = AsyncValue.loading();

    final getResponse = await sl<ManageProjectUsecase>()
        .createToDoProject(toDo: toDoEntity)
        .run();

    getResponse.fold((l) {
      state = AsyncValue.error(l.error!, l.stackTrace!);
    }, (r) {
      state = AsyncValue.data(r);
    });
  }
}
