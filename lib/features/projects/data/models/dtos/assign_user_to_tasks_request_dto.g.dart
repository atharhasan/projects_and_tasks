// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assign_user_to_tasks_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssignUserToTasksRequestDTO _$AssignUserToTasksRequestDTOFromJson(
        Map<String, dynamic> json) =>
    AssignUserToTasksRequestDTO(
      userId: (json['userId'] as num).toInt(),
      taskIds: (json['taskIds'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$AssignUserToTasksRequestDTOToJson(
        AssignUserToTasksRequestDTO instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'taskIds': instance.taskIds,
    };
