import 'package:_8com_project/core/api_helper/api_result.dart';

import '../entities/user.dart';

abstract class AuthRepository {
  Future<ApiResult<User>> login(
      {required String userName, required String password});

  Future<ApiResult<User>> register({
    required String username,
    required String email,
    required String password,
  });

  Future<void> cacheUser(User user);

  Future<User?> getCachedUser();

  Future<void> clearSession();
}
