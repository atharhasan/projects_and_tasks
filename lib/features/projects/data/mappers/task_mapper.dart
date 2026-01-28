import '../../domain/entities/task.dart';
import '../models/dtos/task_response_dto.dart';

class TaskMapper {
  /// Convert TaskResponseDTO to Task entity
  static Task fromTaskResponseDTO(TaskResponseDTO dto) {
    return Task(
      id: dto.id,
      projectId: dto.projectId,
      projectName: dto.projectName,
      title: dto.title,
      description: dto.description,
      status: dto.status,
      assignedUserId: dto.assignedUserId,
    );
  }

  /// Convert list of TaskResponseDTO to Task entities
  static List<Task> fromTaskResponseDTOList(List<TaskResponseDTO> dtoList) {
    return dtoList.map((dto) => fromTaskResponseDTO(dto)).toList();
  }
}
