import 'package:fpdart/fpdart.dart';
import 'package:to_do_app_flutter/core/exception/base_exception.dart';
import 'package:to_do_app_flutter/core/models/user_model.dart';
import 'package:to_do_app_flutter/features/ManageProject/data/models/to_do_model.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/create_project_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/project_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_entity.dart';

abstract interface class ManageProjectRemoteRepository {
  // function to get all project within team
  TaskEither<BaseException, List<ProjectEntity>> getAllProjectWithinTeam(
      {required int teamId});

  // function to create project within team
  TaskEither<BaseException, String> createProjectWithinTeam(
      {required CreateProjectEntity projectEntity});

  // function to delete project
  TaskEither<BaseException, String> deleteProject({required int projectId});

  // function to get project detail
  TaskEither<BaseException, ProjectEntity> getProjectDetail(
      {required int projectId});

  // function to get all to do within project
  TaskEither<BaseException, List<ToDoEntity>> getAllToDoProject(
      {required int projectId});

  // function to delete todo project
  TaskEither<BaseException, String> deleteToDoProject({required int toDoId});

  // function to update todo project
  TaskEither<BaseException, String> updateToDoProject(
      {required ToDoEntity toDoEntity});

  // function to get user detail
  TaskEither<BaseException, UserModel> getUserLeaderDetail(
      {required String userId});

  // function to create todo project
  TaskEither<BaseException, ToDoEntity> createToDoProject(
      {required ToDoEntity toDo});
}
