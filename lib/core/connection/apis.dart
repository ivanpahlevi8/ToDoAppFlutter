import 'package:to_do_app_flutter/core/constants/api_url.dart';
import 'package:to_do_app_flutter/features/ManageProject/data/models/to_do_model.dart';

class Apis {
  late final List<String> _urlWithoutAuth;

  Apis() : _urlWithoutAuth = ['login', 'register'];

  bool requiresAuthorization(String requestUrl) =>
      !_urlWithoutAuth.any((url) => requestUrl.contains(url));

  // create local function to create uri
  Uri _buildUri(
    String endPoint, {
    Iterable<String> pathName = const [],
    Map<String, String>? queryParams,
  }) {
    return Uri(
      scheme: 'https',
      host: ApiUrl.baseUrls,
      path: [endPoint, ...pathName].join('/').replaceAll('//', '/'),
      queryParameters:
          (queryParams != null && queryParams.isNotEmpty) ? queryParams : null,
    );
  }

  // create login uri
  Uri getLoginUri() {
    return _buildUri(ApiUrl.logiUrl);
  }

  // create register uri
  Uri getRegisterUri() {
    return _buildUri(ApiUrl.registerUser);
  }

  // create search user by username API
  Uri getSearchUserByUsernameURI({required String username}) {
    return _buildUri(ApiUrl.getUser, queryParams: {"userName": username});
  }

  // create send user connection API
  Uri sendUserConnectionURI() {
    return _buildUri(ApiUrl.sendUserConenction);
  }

  // create function to generate URI for getting is connected
  Uri getIsConenctedURI({
    required String userId,
    required String userConnectionId,
  }) {
    return _buildUri(
      ApiUrl.getIsConnected,
      queryParams: {"userId": userId, "userConnectedId": userConnectionId},
    );
  }

  // create fucntion to create URI for get all request connection by user
  Uri getGetAllRequestConenctionByUser({required String loginUserId}) {
    return _buildUri(
      ApiUrl.getRequestConnectionByUser,
      queryParams: {"userId": loginUserId},
    );
  }

  // function to create URI for get user by id
  Uri getUserByIdUrl({required String userId}) {
    return _buildUri(ApiUrl.getUserById, queryParams: {"userId": userId});
  }

  // function to create url for get all request connection to user
  Uri getAllRequestConnectionToUser({required String loginUserId}) {
    return _buildUri(
      ApiUrl.getRequestConnectionToUser,
      queryParams: {"requesterId": loginUserId},
    );
  }

  // function to create url for remove connection
  Uri getRemoveConnectionUrl({required int connectionId}) {
    return _buildUri(
      ApiUrl.removeConnection,
      queryParams: {"connectionId": connectionId.toString()},
    );
  }

  // function to create url for declined connection
  Uri getDeclineConnectionUrl({required int connectionId}) {
    return _buildUri(
      ApiUrl.declineConnectionRequest,
      queryParams: {"connectionId": connectionId.toString()},
    );
  }

  // function to create url for accept connection
  Uri getAcceptConnectionUrl({required int connectionId}) {
    return _buildUri(
      ApiUrl.acceptConnectionRequest,
      queryParams: {"connectionId": connectionId.toString()},
    );
  }

  // function to create url to get all request connection rejected by user
  Uri getAllRequestConnectionRejectedByUser({required String userId}) {
    return _buildUri(
      ApiUrl.getConnectionRejectionToUser,
      queryParams: {"userId": userId},
    );
  }

  // function to get all connection from user
  Uri getAllConnectionUserUrl({required String userId}) {
    return _buildUri(
      ApiUrl.getAllConnectionUser,
      queryParams: {"userId": userId},
    );
  }

  // function to disconnect
  Uri getDisconnectConnectionUrl({required int connectionId}) {
    return _buildUri(
      ApiUrl.disconnectConnection,
      queryParams: {"connectionId": connectionId.toString()},
    );
  }

  // function to get all disconnect connection by other
  Uri getConnectionDisconnectByOther({required String userId}) {
    return _buildUri(
      ApiUrl.getAllConnectionDisconnectByOther,
      queryParams: {"userId": userId},
    );
  }

  // function to get all disconnect connection by user
  Uri getConnectionDisconnectByUser({required String userId}) {
    return _buildUri(
      ApiUrl.getAllConnectionDisconnectByYou,
      queryParams: {"userId": userId},
    );
  }

  /// Url for team
  Uri getAllTeamByUser({required String userId}) {
    return _buildUri(ApiUrl.getAllTeamByUser, queryParams: {"userId": userId});
  }

  Uri createTeam() {
    return _buildUri(ApiUrl.createTeamUrl);
  }

  Uri deleteTeam({required int teamId}) {
    return _buildUri(
      ApiUrl.deleteTeamUrl,
      queryParams: {"teamId": teamId.toString()},
    );
  }

  Uri unAssignUserFromTeam({required String userId, required int teamId}) {
    return _buildUri(
      ApiUrl.unassignUserFromTeam,
      queryParams: {"userId": userId.toString(), "teamId": teamId.toString()},
    );
  }

  Uri getTeamDetail({required int teamId}) {
    return _buildUri(
      ApiUrl.getTeamDetail,
      queryParams: {"teamId": teamId.toString()},
    );
  }

  Uri createTeamRole() {
    return _buildUri(ApiUrl.createTeamRole);
  }

  Uri deleteTeamRole({required int teamRoleId}) {
    return _buildUri(
      ApiUrl.deleteTeamRole,
      queryParams: {"teamRoleId": teamRoleId.toString()},
    );
  }

  Uri searchConnectionUser({
    required String name,
    required String loginUserId,
  }) {
    return _buildUri(
      ApiUrl.searchConnectionUser,
      queryParams: {"name": name, "userId": loginUserId},
    );
  }

  Uri assignUserToTeam({
    required String userId,
    required int teamId,
    required int teamRoleId,
  }) {
    return _buildUri(
      ApiUrl.assignUserToTeam,
      queryParams: {
        "userId": userId,
        "teamId": teamId.toString(),
        "teamRoleId": teamRoleId.toString(),
      },
    );
  }

  Uri getTeamRoles({required int teamId}) {
    return _buildUri(
      ApiUrl.getAllTeamRoles,
      queryParams: {"teamId": teamId.toString()},
    );
  }

  // uri for get all project within team
  Uri getAllProjectByTeam({required int teamId}) {
    return _buildUri(ApiUrl.getAllProjectByTeam,
        queryParams: {"teamId": teamId.toString()});
  }

  // uri for create project within team
  Uri createProjectWithinTeam() {
    return _buildUri(ApiUrl.createProjectWithinTeam);
  }

  // uri for delete project
  Uri deleteProject({required int projectId}) {
    return _buildUri(ApiUrl.deleteProject,
        queryParams: {"projectId": projectId.toString()});
  }

  // Uri for detail project
  Uri detailProject({required int projectId}) {
    return _buildUri(ApiUrl.getProjectDetail,
        queryParams: {"projectId": projectId.toString()});
  }

  // Uri to get to do within project
  Uri getToDoProject({required int projectId}) {
    return _buildUri(ApiUrl.getToDoProject,
        queryParams: {"projectId": projectId.toString()});
  }

  // Uri to delete todo
  Uri deleteToDoProject({required int toDoId}) {
    return _buildUri(ApiUrl.deleteToDoProject,
        queryParams: {"toDoId": toDoId.toString()});
  }

  // uri to update to do
  Uri updateToDoProject({required ToDoModel toDo}) {
    return _buildUri(ApiUrl.updateToDoProject);
  }

  // uri to create to do
  Uri createToDoProject() {
    return _buildUri(ApiUrl.createToDoProject);
  }

  // uri to get project summary dashboard data
  Uri getProjectSummaryDashboard({required String userId}) {
    return _buildUri(ApiUrl.getProjectSummaryDashboard,
        queryParams: {"userId": userId});
  }

  // uri to get todo summary dashboard data
  Uri getToDoSummaryDashboard({required String userId}) {
    return _buildUri(ApiUrl.getToDoSummaryDashboard,
        queryParams: {"userId": userId});
  }

  // uri to get team summary dashboard
  Uri getTeamSummaryDahsboard({required String userId}) {
    return _buildUri(ApiUrl.getTeamSummaryDashboard,
        queryParams: {"userId": userId});
  }

  // uri to get connection summary dashboard
  Uri getConnectionSummaryDashboard({required String userId}) {
    return _buildUri(ApiUrl.getConnectionSummaryDashboard,
        queryParams: {"userId": userId});
  }

  // uri to get to do performance
  Uri getToDoPerformance({required String userId}) {
    return _buildUri(ApiUrl.getToDoPerformance,
        queryParams: {"userId": userId});
  }

  // uri to get project performance
  Uri getProjectPerformance({required String userId}) {
    return _buildUri(ApiUrl.getProjectPerformance,
        queryParams: {"userId": userId});
  }

  // uri to get team performance
  Uri getTeamPerformance({required String userId}) {
    return _buildUri(ApiUrl.getTeamPerformance,
        queryParams: {"userId": userId});
  }

  // uri to get connection performance
  Uri getConnectionPerformance({required String userId}) {
    return _buildUri(ApiUrl.getConnectionPerformance,
        queryParams: {"userId": userId});
  }

  // uri to get todo chart performance
  Uri getToDoChartPerformance({required String userId, required int year}) {
    return _buildUri(ApiUrl.getToDoChartPerformance,
        queryParams: {"userId": userId, "year": year.toString()});
  }

  // uri to get project chart performance
  Uri getProjectChartPerformance({required String userId, required int year}) {
    return _buildUri(ApiUrl.getProjectChartPerformance,
        queryParams: {"userId": userId, "year": year.toString()});
  }

  // uri to get team chart performance
  Uri getTeamChartPerformance({required String userId, required int year}) {
    return _buildUri(ApiUrl.getTeamChartPerformance,
        queryParams: {"userId": userId, "year": year.toString()});
  }

  // uri to get connection chart performance
  Uri getConnectionChartPerformance(
      {required String userId, required int year}) {
    return _buildUri(ApiUrl.getConnectionChartPerformance,
        queryParams: {"userId": userId, "year": year.toString()});
  }
}
