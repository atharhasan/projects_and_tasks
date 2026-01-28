import 'package:_8com_project/core/api_helper/api_result.dart';
import 'package:_8com_project/core/errors/api_error_handler.dart';
import 'package:_8com_project/features/auth/data/datasources/auth_api_client.dart';
import 'package:_8com_project/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:_8com_project/core/api_helper/dio_factory.dart';

import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../mappers/auth_mapper.dart';
import '../models/dtos/login_request_dto.dart';
import '../models/dtos/login_response_dto.dart';
import '../models/dtos/register_request_dto.dart';
import '../models/dtos/register_response_dto.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({
    required this.authApiClient,
    required this.authLocalDataSource,
  });

  final AuthApiClient authApiClient;
  final AuthLocalDataSource authLocalDataSource;

  @override
  Future<ApiResult<User>> login({
    required String userName,
    required String password,
  }) async {
    try {
      LoginResponseDTO loginResponseDTO = await authApiClient.login(
        LoginRequestDTO(userName: userName, password: password),
      );

      // Mapping the response model to entity
      User user = AuthMapper.fromLoginResponseDTO(loginResponseDTO);

      if (user.token != null) {
        await authLocalDataSource.cacheAuthData(
          token: user.token!,
          userId: user.id,
          userName: user.name ?? user.email,
          email: user.email,
        );
        DioFactory.setTokenIntoHeaderAfterLogin(user.token!);
      }
      return ApiResult.success(user);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<User>> register({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      RegisterResponseDTO registerResponseDTO = await authApiClient.register(
        RegisterRequestDTO(
          username: username,
          email: email,
          password: password,
        ),
      );

      // Mapping the response model to entity
      User user = AuthMapper.fromRegisterResponseDTO(registerResponseDTO);

      if (user.token != null) {
        await authLocalDataSource.cacheAuthData(
          token: user.token!,
          userId: user.id,
          userName: user.name ?? user.email,
          email: user.email,
        );
        DioFactory.setTokenIntoHeaderAfterLogin(user.token!);
      }
      return ApiResult.success(user);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<void> cacheUser(User user) async {
    if (user.token == null) {
      return;
    }
    await authLocalDataSource.cacheAuthData(
      token: user.token!,
      userId: user.id,
      userName: user.name ?? user.email,
      email: user.email,
    );
    DioFactory.setTokenIntoHeaderAfterLogin(user.token!);
  }

  @override
  Future<User?> getCachedUser() async {
    final token = await authLocalDataSource.getToken();
    if (token == null || token.isEmpty) {
      return null;
    }
    final userId = await authLocalDataSource.getUserId();
    final name = await authLocalDataSource.getUserName();
    final email = await authLocalDataSource.getEmail();
    if (userId == null || email == null) {
      return null;
    }
    DioFactory.setTokenIntoHeaderAfterLogin(token);
    return User(
      id: userId,
      email: email,
      name: name,
      token: token,
    );
  }

  @override
  Future<void> clearSession() async {
    await authLocalDataSource.clear();
  }
}
