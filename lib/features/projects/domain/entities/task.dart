class Task {
  const Task({
    required this.id,
    required this.projectId,
    required this.projectName,
    required this.title,
    required this.description,
    required this.status,
    this.assignedUserId,
  });

  final int id;
  final int projectId;
  final String projectName;
  final String title;
  final String description;
  final String status;
  final int? assignedUserId;
}
