import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/api_helper/api_result.dart';
import '../../../../core/errors/app_exception.dart';
import '../../domain/entities/project.dart';
import '../../domain/usecases/create_project.dart';
import '../../domain/usecases/create_project_with_tasks.dart';
import '../../domain/usecases/get_projects.dart';

enum ProjectStatus { idle, loading, ready, error }

class ProjectState {
  const ProjectState({
    this.status = ProjectStatus.idle,
    this.projects = const <Project>[],
    this.message,
  });

  final ProjectStatus status;
  final List<Project> projects;
  final String? message;

  ProjectState copyWith({
    ProjectStatus? status,
    List<Project>? projects,
    String? message,
  }) {
    return ProjectState(
      status: status ?? this.status,
      projects: projects ?? this.projects,
      message: message,
    );
  }
}

class ProjectCubit extends Cubit<ProjectState> {
  ProjectCubit({
    required this.getProjects,
    required this.createProject,
    required this.createProjectWithTasks,
  }) : super(const ProjectState());

  final GetProjectsUseCase getProjects;
  final CreateProjectUseCase createProject;
  final CreateProjectWithTasksUseCase createProjectWithTasks;

  String? _userId;

  void bindUser(String userId) {
    if (_userId == userId) {
      return;
    }
    _userId = userId;
    loadProjects();
  }

  Future<void> loadProjects() async {
    if (_userId == null) {
      return;
    }
    emit(state.copyWith(status: ProjectStatus.loading, message: null));
    try {
      final projects = await getProjects(_userId!);
      emit(
        ProjectState(
          status: ProjectStatus.ready,
          projects: projects,
        ),
      );
    } catch (error) {
      final message =
          error is AppException ? error.message : 'Unable to load projects';
      emit(ProjectState(status: ProjectStatus.error, message: message));
    }
  }

  Future<Project?> createNewProject({
    required String name,
    required String description,
  }) async {
    emit(state.copyWith(status: ProjectStatus.loading, message: null));
    try {
      final result = await createProject(name: name, description: description);
      if (result is Success<Project>) {
        final project = result.data;
        final updated = List<Project>.from(state.projects)..add(project);
        emit(state.copyWith(status: ProjectStatus.ready, projects: updated));
        return project;
      } else {
        final failure = result as Failure<Project>;
        emit(state.copyWith(
          status: ProjectStatus.error,
          message: failure.message,
        ));
        return null;
      }
    } catch (error) {
      final message =
          error is AppException ? error.message : 'Unable to create project';
      emit(state.copyWith(status: ProjectStatus.error, message: message));
      return null;
    }
  }

  Future<Project?> createProjectWithTasksMethod({
    required String name,
    required String description,
    required List<Map<String, dynamic>> tasks,
  }) async {
    emit(state.copyWith(status: ProjectStatus.loading, message: null));
    try {
      final result = await createProjectWithTasks(
        name: name,
        description: description,
        tasks: tasks,
      );
      if (result is Success<Project>) {
        final project = result.data;
        final updated = List<Project>.from(state.projects)..add(project);
        emit(state.copyWith(status: ProjectStatus.ready, projects: updated));
        return project;
      } else {
        final failure = result as Failure<Project>;
        emit(state.copyWith(
          status: ProjectStatus.error,
          message: failure.message,
        ));
        return null;
      }
    } catch (error) {
      final message =
          error is AppException ? error.message : 'Unable to create project';
      emit(state.copyWith(status: ProjectStatus.error, message: message));
      return null;
    }
  }

  void reset() {
    emit(const ProjectState());
    _userId = null;
  }
}
