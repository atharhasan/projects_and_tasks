// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_tasks_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateTasksRequestDTO _$CreateTasksRequestDTOFromJson(
        Map<String, dynamic> json) =>
    CreateTasksRequestDTO(
      tasks: (json['tasks'] as List<dynamic>)
          .map((e) => TaskItemDTO.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CreateTasksRequestDTOToJson(
        CreateTasksRequestDTO instance) =>
    <String, dynamic>{
      'tasks': instance.tasks.map((e) => e.toJson()).toList(),
    };
