class ApiConstants {
  static const String apiBaseUrl = "http://redfaire.ddns.net:8080/api/";

  // Endpoints
  //auth
  static const String register = "auth/register";
  static const String login = "auth/login";

  //projects
  static const String createProject = "project";
  static const String getProjects = "projects";
  static const String createProjectWithTask = "projects/with-tasks";
  static const String createTaskForProject = "projects/{projectId}/add_tasks";
  static const String getProjectTasks = "projects/{projectId}/tasks";
  static const String assignUserToTask = "tasks/assign";
  static const String changeTaskStatus = "tasks/{taskId}/status";
}
