import 'package:fpdart/fpdart.dart';
import 'package:to_do_app_flutter/core/exception/base_exception.dart';
import 'package:to_do_app_flutter/core/models/user_model.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/create_project_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/project_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/repositories/manage_project_remote_repository.dart';

class ManageProjectUsecase {
  final ManageProjectRemoteRepository manageProjectRemoteRepository;

  ManageProjectUsecase({required this.manageProjectRemoteRepository});

  // function to get all project within team
  TaskEither<BaseException, List<ProjectEntity>> getAllProjectWithinTeam(
      {required int teamId}) {
    return manageProjectRemoteRepository.getAllProjectWithinTeam(
        teamId: teamId);
  }

  // function to create project within team
  TaskEither<BaseException, String> createProjectWithinTeam(
      {required CreateProjectEntity createProject}) {
    return manageProjectRemoteRepository.createProjectWithinTeam(
        projectEntity: createProject);
  }

  // function to remove project
  TaskEither<BaseException, String> removeProject({required int projectId}) {
    return manageProjectRemoteRepository.deleteProject(projectId: projectId);
  }

  // function to get project detail
  TaskEither<BaseException, ProjectEntity> getProjectDetail(
      {required int projectId}) {
    return manageProjectRemoteRepository.getProjectDetail(projectId: projectId);
  }

  // function to get all to do within project
  TaskEither<BaseException, List<ToDoEntity>> getToDoProject(
      {required int projectId}) {
    return manageProjectRemoteRepository.getAllToDoProject(
        projectId: projectId);
  }

  // function to delete todo project
  TaskEither<BaseException, String> deleteToDoProject({required int toDoId}) {
    return manageProjectRemoteRepository.deleteToDoProject(toDoId: toDoId);
  }

  // function to update todo project
  TaskEither<BaseException, String> updateToDoproject(
      {required ToDoEntity toDo}) {
    return manageProjectRemoteRepository.updateToDoProject(toDoEntity: toDo);
  }

  // function to get user leader detail
  TaskEither<BaseException, UserModel> getUserLeaderDetail(
      {required String userId}) {
    return manageProjectRemoteRepository.getUserLeaderDetail(userId: userId);
  }

  // function to create todo project
  TaskEither<BaseException, ToDoEntity> createToDoProject(
      {required ToDoEntity toDo}) {
    return manageProjectRemoteRepository.createToDoProject(toDo: toDo);
  }
}
