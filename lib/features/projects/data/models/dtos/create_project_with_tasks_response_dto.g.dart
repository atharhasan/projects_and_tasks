// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_project_with_tasks_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateProjectWithTasksResponseDTO _$CreateProjectWithTasksResponseDTOFromJson(
        Map<String, dynamic> json) =>
    CreateProjectWithTasksResponseDTO(
      projectId: (json['projectId'] as num).toInt(),
      projectName: json['projectName'] as String,
      projectDescription: json['projectDescription'] as String,
      projectCreatedAt: json['projectCreatedAt'] as String,
      tasks: (json['tasks'] as List<dynamic>)
          .map((e) => TaskDetailDTO.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CreateProjectWithTasksResponseDTOToJson(
        CreateProjectWithTasksResponseDTO instance) =>
    <String, dynamic>{
      'projectId': instance.projectId,
      'projectName': instance.projectName,
      'projectDescription': instance.projectDescription,
      'projectCreatedAt': instance.projectCreatedAt,
      'tasks': instance.tasks,
    };

TaskDetailDTO _$TaskDetailDTOFromJson(Map<String, dynamic> json) =>
    TaskDetailDTO(
      id: (json['id'] as num).toInt(),
      projectId: (json['projectId'] as num).toInt(),
      projectName: json['projectName'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$TaskDetailDTOToJson(TaskDetailDTO instance) =>
    <String, dynamic>{
      'id': instance.id,
      'projectId': instance.projectId,
      'projectName': instance.projectName,
      'title': instance.title,
      'description': instance.description,
      'status': instance.status,
    };
