import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../features/auth/data/datasources/auth_api_client.dart';
import '../../features/auth/data/datasources/auth_local_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_cached_user.dart';
import '../../features/auth/domain/usecases/login.dart';
import '../../features/auth/domain/usecases/logout.dart';
import '../../features/auth/domain/usecases/register.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/projects/data/datasources/project_api_client.dart';
import '../../features/projects/data/datasources/project_remote_data_source.dart';
import '../../features/projects/data/datasources/task_remote_data_source.dart';
import '../../features/projects/data/repositories/project_repository_impl.dart';
import '../../features/projects/data/repositories/task_repository_impl.dart';
import '../../features/projects/domain/repositories/project_repository.dart';
import '../../features/projects/domain/repositories/task_repository.dart';
import '../../features/projects/domain/usecases/assign_user_to_tasks.dart';
import '../../features/projects/domain/usecases/change_task_status.dart';
import '../../features/projects/domain/usecases/create_project.dart';
import '../../features/projects/domain/usecases/create_project_with_tasks.dart';
import '../../features/projects/domain/usecases/create_tasks.dart';
import '../../features/projects/domain/usecases/get_project_tasks.dart';
import '../../features/projects/domain/usecases/get_projects.dart';
import '../../features/projects/presentation/cubit/project_cubit.dart';
import '../../features/projects/presentation/cubit/task_cubit.dart';
import '../api_helper/api_constants.dart';
import '../api_helper/dio_factory.dart';
import '../storage/secure_storage_service.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // API Client
  final dio = Dio(BaseOptions(
    baseUrl: ApiConstants.apiBaseUrl,
    connectTimeout: const Duration(seconds: 60),
    receiveTimeout: const Duration(seconds: 60),
  ));
  DioFactory.dio = dio;

  // Add Pretty Dio Logger
  dio.interceptors.add(
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
      maxWidth: 90,
    ),
  );

  // Storage
  getIt.registerLazySingleton<SecureStorageService>(
    () => SecureStorageService(const FlutterSecureStorage()),
  );

  // API Clients
  getIt.registerSingleton<AuthApiClient>(AuthApiClient(dio));
  getIt.registerSingleton<ProjectApiClient>(ProjectApiClient(dio));

  // Data Sources
  getIt.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSource(secureStorage: getIt()),
  );
  getIt.registerLazySingleton<ProjectRemoteDataSource>(
    () => ProjectRemoteDataSource(projectApiClient: getIt()),
  );
  getIt.registerLazySingleton<TaskRemoteDataSource>(
    () => TaskRemoteDataSource(projectApiClient: getIt()),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authApiClient: getIt(),
      authLocalDataSource: getIt(),
    ),
  );
  getIt.registerLazySingleton<ProjectRepository>(
    () => ProjectRepositoryImpl(projectRemoteDataSource: getIt()),
  );
  getIt.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(taskRemoteDataSource: getIt()),
  );

  // Use Cases
  getIt.registerLazySingleton(() => LoginUseCase(getIt()));
  getIt.registerLazySingleton(() => RegisterUseCase(getIt()));
  getIt.registerLazySingleton(() => GetCachedUserUseCase(getIt()));
  getIt.registerLazySingleton(() => LogoutUseCase(getIt()));
  getIt.registerLazySingleton(() => GetProjectsUseCase(getIt()));
  getIt.registerLazySingleton<CreateProjectUseCase>(
      () => CreateProjectUseCase(getIt()));
  getIt.registerLazySingleton<CreateProjectWithTasksUseCase>(
      () => CreateProjectWithTasksUseCase(getIt()));
  getIt.registerLazySingleton(() => CreateTasksUseCase(getIt()));
  getIt.registerLazySingleton(() => GetProjectTasksUseCase(getIt()));
  getIt.registerLazySingleton<AssignUserToTasksUseCase>(
      () => AssignUserToTasksUseCase(getIt()));
  getIt.registerLazySingleton<ChangeTaskStatusUseCase>(
      () => ChangeTaskStatusUseCase(getIt()));

  // Cubits - Use Singleton so they persist across screens
  getIt.registerSingleton(
    AuthCubit(
      login: getIt(),
      register: getIt(),
      getCachedUser: getIt(),
      logout: getIt(),
    ),
  );
  getIt.registerSingleton(
    ProjectCubit(
      getProjects: getIt(),
      createProject: getIt(),
      createProjectWithTasks: getIt(),
    ),
  );
  getIt.registerFactory(
    () => TaskCubit(
      createTasks: getIt(),
      getProjectTasks: getIt(),
      assignUserToTasks: getIt(),
      changeTaskStatus: getIt(),
    ),
  );
}
