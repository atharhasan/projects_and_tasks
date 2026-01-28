import 'package:_8com_project/core/errors/api_error_handler.dart';

import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_remote_data_source.dart';
import '../mappers/task_mapper.dart';
import '../models/dtos/task_item_dto.dart';
import '../models/dtos/task_response_dto.dart';

class TaskRepositoryImpl implements TaskRepository {
  const TaskRepositoryImpl({required this.taskRemoteDataSource});

  final TaskRemoteDataSource taskRemoteDataSource;

  @override
  Future<List<Task>> createTasks({
    required String projectId,
    required List<Map<String, String>> tasks,
  }) async {
    try {
      List<TaskItemDTO> taskDTOs = tasks
          .map((task) => TaskItemDTO(
                title: task['title']!,
                description: task['description']!,
                status: task['status']!,
              ))
          .toList();

      List<TaskResponseDTO> tasksDTO = await taskRemoteDataSource.createTasks(
        projectId: projectId,
        tasks: taskDTOs,
      );

      return TaskMapper.fromTaskResponseDTOList(tasksDTO);
    } catch (error) {
      throw ApiErrorHandler.handle(error);
    }
  }

  @override
  Future<List<Task>> getProjectTasks(String projectId) async {
    try {
      List<TaskResponseDTO> tasksDTO =
          await taskRemoteDataSource.getProjectTasks(projectId);

      return TaskMapper.fromTaskResponseDTOList(tasksDTO);
    } catch (error) {
      throw ApiErrorHandler.handle(error);
    }
  }

  @override
  Future<List<Task>> assignUserToTasks({
    required int userId,
    required List<int> taskIds,
  }) async {
    try {
      final response = await taskRemoteDataSource.assignUserToTasks(
        userId: userId,
        taskIds: taskIds,
      );

      return response
          .map((dto) => Task(
                id: dto.id,
                projectId: dto.projectId,
                projectName: dto.projectName,
                title: dto.title,
                description: dto.description,
                status: dto.status,
                assignedUserId: dto.assignedUserId,
              ))
          .toList();
    } catch (error) {
      throw ApiErrorHandler.handle(error);
    }
  }

  @override
  Future<Task> changeTaskStatus({
    required int taskId,
    required String status,
  }) async {
    try {
      final response = await taskRemoteDataSource.changeTaskStatus(
        taskId: taskId,
        status: status,
      );

      return TaskMapper.fromTaskResponseDTO(response);
    } catch (error) {
      throw ApiErrorHandler.handle(error);
    }
  }
}
