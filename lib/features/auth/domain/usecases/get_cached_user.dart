import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class GetCachedUserUseCase {
  const GetCachedUserUseCase(this.repository);

  final AuthRepository repository;

  Future<User?> call() {
    return repository.getCachedUser();
  }
}
