// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_project_with_tasks_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateProjectWithTasksRequestDTO _$CreateProjectWithTasksRequestDTOFromJson(
        Map<String, dynamic> json) =>
    CreateProjectWithTasksRequestDTO(
      name: json['name'] as String,
      description: json['description'] as String,
      tasks: (json['tasks'] as List<dynamic>)
          .map((e) => TaskItemDTO.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CreateProjectWithTasksRequestDTOToJson(
        CreateProjectWithTasksRequestDTO instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'tasks': instance.tasks.map((e) => e.toJson()).toList(),
    };
