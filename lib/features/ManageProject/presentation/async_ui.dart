import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_app_flutter/core/extensions/snackbar_extension.dart';
import 'package:to_do_app_flutter/core/widget/custom_loading_dialog.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/project_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/to_do_pointer_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/get_leader_detail_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/get_project_team_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/get_todo_project_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/get_todo_summary.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/todo_stream_proider.dart';

extension ActionProjectExtension on AsyncValue<String?> {
  Future<void> onCreateProject(
      BuildContext context, WidgetRef ref, int teamId) async {
    when(data: (data) {
      if (data != null) {
        // pop up loading dialog
        if (context.canPop()) {
          context.pop();
        }

        // invalidate get all project within team
        ref
            .read(getProjectTeamProviderProvider.notifier)
            .getAllProjectByTeam(teamId: teamId);

        // show success snackbar
        context.showSuccessSnackBar(message: data);
      }
    }, error: (error, stackTrace) {
      // pop up loading dialog
      if (context.canPop()) {
        context.pop();
      }

      // show error message
      context.showErrorSnackBar(
          message:
              "Error Happen : ${error.toString()}, ${stackTrace.toString()}");
    }, loading: () {
      // show loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return const CustomLoadingDialog();
        },
      );
    });
  }

  Future<void> onDeleteProject(
      BuildContext context, WidgetRef ref, int teamId) async {
    when(data: (data) {
      // check on data
      if (data != null) {
        // pop loading dialog
        if (context.canPop()) {
          context.pop();
        }

        // invalidate get all project
        ref
            .read(getProjectTeamProviderProvider.notifier)
            .getAllProjectByTeam(teamId: teamId);

        // show success message
        context.showSuccessSnackBar(message: data);
      }
    }, error: ((error, stackTrace) {
      // pop loading dialog
      if (context.canPop()) {
        context.pop();
      }

      // show error message
      context.showErrorSnackBar(
          message: "Error : ${error.toString()}, ${stackTrace.toString()}");
    }), loading: () {
      // show loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return const CustomLoadingDialog();
        },
      );
    });
  }
}

// extension for to do
extension ToDoProjectExtension on AsyncValue<ToDoPointerEntity?> {
  Future<void> onDeleteToDo(BuildContext context, WidgetRef ref) async {
    when(data: (data) {
      if (data != null) {
        // pop up loading dialog
        if (context.canPop()) {
          context.pop();
        }

        // broadcast to do
        ref.read(toDoNotifier.notifier).handleDeleteSocket(toDo: data.toDoItem);

        // show success snackbar
        context.showSuccessSnackBar(message: "Success Delete To Do");
      }
    }, error: (error, stackTrace) {
      // pop up loading dialog
      if (context.canPop()) {
        context.pop();
      }

      // show error message
      context.showErrorSnackBar(
          message:
              "Error Happen : ${error.toString()}, ${stackTrace.toString()}");
    }, loading: () {
      // show loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return const CustomLoadingDialog();
        },
      );
    });
  }

  // handle update to do
  Future<void> onUpdateToDo(
      BuildContext context, WidgetRef ref, int projectId) async {
    when(data: (data) {
      if (data != null) {
        // pop up loading dialog
        if (context.canPop()) {
          context.pop();
        }

        // broadcast to do, for update
        ref
            .read(toDoNotifier.notifier)
            .handleUpdateSocket(toDoPointerEntity: data);

        // update to do items
        ref
            .read(getToDoProjectProviderProvider.notifier)
            .getToDoProject(projectId: projectId);

        ref
            .read(getToDoSummaryProvider.notifier)
            .getToDoSummary(projectId: projectId);

        // show success snackbar
        context.showSuccessSnackBar(message: "Success Update To Do");
      }
    }, error: (error, stackTrace) {
      // pop up loading dialog
      if (context.canPop()) {
        context.pop();
      }

      // show error message
      context.showErrorSnackBar(
          message:
              "Error Happen : ${error.toString()}, ${stackTrace.toString()}");
    }, loading: () {
      // show loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return const CustomLoadingDialog();
        },
      );
    });
  }
}

// extension for create to do
extension CreateToDoProjectExtension on AsyncValue<ToDoEntity?> {
  Future<void> onCreateToDo(BuildContext context, WidgetRef ref) async {
    when(data: (data) {
      if (data != null) {
        // pop up loading dialog
        if (context.canPop()) {
          context.pop();
        }

        // broadcast to do
        ref.read(toDoNotifier.notifier).handleCreateToDo(ToDoPointerEntity(
            toDoPointerState: "",
            targetToDoState: "CREATED_TO_DO",
            toDoItem: data));

        // show success snackbar
        context.showSuccessSnackBar(message: "Success create to-do");
      }
    }, error: (error, stackTrace) {
      // pop up loading dialog
      if (context.canPop()) {
        context.pop();
      }

      // show error message
      context.showErrorSnackBar(
          message:
              "Error Happen : ${error.toString()}, ${stackTrace.toString()}");
    }, loading: () {
      // show loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return const CustomLoadingDialog();
        },
      );
    });
  }
}

// extension for manage project detail
extension InitProjectDetailExtenstion on AsyncValue<ProjectEntity?> {
  Future<void> onInitProjectDetail(BuildContext context, WidgetRef ref) async {
    when(
        data: (data) {
          if (data != null) {
            // init leader detail
            ref
                .read(getLeaderDetailProviderProvider.notifier)
                .getLeaderDetail(userId: data.projectLeadUserId);

            // init number to do summary
            ref
                .read(getToDoProjectProviderProvider.notifier)
                .getToDoProject(projectId: data.projectId, withSocket: true);

            ref
                .read(getToDoSummaryProvider.notifier)
                .getToDoSummary(projectId: data.projectId);
          }
        },
        error: (error, stackTrace) {},
        loading: () {});
  }
}
