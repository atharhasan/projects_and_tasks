import '../../../../core/api_helper/api_result.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  const LoginUseCase(this.repository);

  final AuthRepository repository;

  Future<ApiResult<User>> call(
      {required String userName, required String password}) {
    return repository.login(userName: userName, password: password);
  }
}
