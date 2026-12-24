class ApiUrl {
  static const baseUrls = "ivan-portofolio.xyz";

  // authentication urls
  static const logiUrl = "todoapp/api/Auth/login-user";
  static const registerUser = "todoapp/api/Auth/register-user";
  static const getUser = "todoapp/api/Auth/get-username";

  // connection urls
  static const sendUserConenction = "todoapp/api/Connection/send-connection";
  static const getIsConnected = "todoapp/api/Connection/get-is-connected";
  static const getRequestConnectionByUser =
      "todoapp/api/Connection/get-reques-connection";
  static const getUserById = "todoapp/api/Auth/get-userid";
  static const getRequestConnectionToUser =
      "todoapp/api/Connection/get-requested-connection";
  static const removeConnection = "todoapp/api/Connection/remove-connection";
  static const declineConnectionRequest =
      "todoapp/api/Connection/declined-connection";
  static const acceptConnectionRequest =
      "todoapp/api/Connection/accept-connection";
  static const getConnectionRejectionToUser =
      "todoapp/api/Connection/connection-reject-touser";
  static const getAllConnectionUser =
      "todoapp/api/Connection/get-all-connection";
  static const disconnectConnection = "todoapp/api/Connection/unconnect-user";
  static const getAllConnectionDisconnectByOther =
      "todoapp/api/Connection/connection-disconnect-touser";
  static const getAllConnectionDisconnectByYou =
      "todoapp/api/Connection/connection-disconnected-byuser";

  // team manage urls
  static const getAllTeamByUser = "todoapp/api/Team/get-all-team";
  static const createTeamUrl = "todoapp/api/Team/create-team";
  static const deleteTeamUrl = "todoapp/api/Team/delete-team";
  static const unassignUserFromTeam = "todoapp/api/Team/unassign-user-team";
  static const getTeamDetail = "todoapp/api/Team/get-team";
  static const createTeamRole = "todoapp/api/TeamRole/create-teamrole";
  static const deleteTeamRole = "todoapp/api/TeamRole/delete-teamrole";
  static const searchConnectionUser =
      "todoapp/api/Connection/search-connection";
  static const assignUserToTeam = "todoapp/api/Team/assign-user-team";
  static const getAllTeamRoles = "todoapp/api/TeamRole/get-teamroles";

  // project manage urls
  static const getAllProjectByTeam =
      "todoapp/api/Project/get-all-project-byteam";
  static const createProjectWithinTeam = "todoapp/api/Project/create-project";
  static const deleteProject = "todoapp/api/Project/delete-project";
  static const getProjectDetail = "todoapp/api/Project/get-project";
  static const getToDoProject = "todoapp/api/ToDo/get-todo-project";
  static const deleteToDoProject = "todoapp/api/ToDo/delete-todo";
  static const updateToDoProject = "todoapp/api/ToDo/update-todo";
  static const createToDoProject = "todoapp/api/ToDo/create-todo";

  // dashboard urls
  static const getProjectSummaryDashboard =
      "todoapp/api/Dashboard/project-summary";
  static const getToDoSummaryDashboard = "todoapp/api/Dashboard/todo-summary";
  static const getTeamSummaryDashboard = "todoapp/api/Dashboard/team-summary";
  static const getConnectionSummaryDashboard =
      "todoapp/api/Dashboard/connection-summary";

  // performance urls
  static const getToDoPerformance =
      "todoapp/api/Performance/get-todo-performance";
  static const getProjectPerformance =
      "todoapp/api/Performance/get-project-performance";
  static const getTeamPerformance =
      "todoapp/api/Performance/get-team-performance";
  static const getConnectionPerformance =
      "todoapp/api/Performance/get-connection-performance";
  static const getToDoChartPerformance =
      "todoapp/api/Performance/get-todo-performance-chart";
  static const getProjectChartPerformance =
      "todoapp/api/Performance/get-project-performance-chart";
  static const getTeamChartPerformance =
      "todoapp/api/Performance/get-team-performance-chart";
  static const getConnectionChartPerformance =
      "todoapp/api/Performance/get-connection-performance-chart";
}
