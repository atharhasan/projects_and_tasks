import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/api_helper/api_result.dart';
import '../../../../core/errors/app_exception.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/get_cached_user.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/register.dart';

enum AuthStatus { idle, loading, authenticated, error }

class AuthState {
  const AuthState({
    this.status = AuthStatus.idle,
    this.user,
    this.message,
  });

  final AuthStatus status;
  final User? user;
  final String? message;

  AuthState copyWith({AuthStatus? status, User? user, String? message}) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      message: message,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuthState &&
          runtimeType == other.runtimeType &&
          status == other.status &&
          user == other.user &&
          message == other.message;

  @override
  int get hashCode => status.hashCode ^ user.hashCode ^ message.hashCode;
}

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required this.login,
    required this.register,
    required this.getCachedUser,
    required this.logout,
  }) : super(const AuthState());

  final LoginUseCase login;
  final RegisterUseCase register;
  final GetCachedUserUseCase getCachedUser;
  final LogoutUseCase logout;

  Future<void> restoreSession() async {
    final user = await getCachedUser();
    if (user != null) {
      emit(AuthState(status: AuthStatus.authenticated, user: user));
    }
  }

  Future<User?> loginUser(String userName, String password) async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    try {
      final result = await login(userName: userName, password: password);
      if (result is Success<User>) {
        emit(AuthState(
            status: AuthStatus.authenticated, user: (result as Success).data));
        return (result as Success).data;
      } else {
        final failure = result as Failure<User>;
        emit(AuthState(status: AuthStatus.error, message: failure.message));
        return null;
      }
    } catch (error) {
      final message = error is AppException ? error.message : 'Unable to login';
      emit(AuthState(status: AuthStatus.error, message: message));
      return null;
    }
  }

  Future<User?> registerUser(
      String username, String email, String password) async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    try {
      final result = await register(
        username: username,
        email: email,
        password: password,
      );
      if (result is Success<User>) {
        emit(AuthState(
            status: AuthStatus.authenticated, user: (result as Success).data));
        return (result as Success).data;
      } else {
        final failure = result as Failure<User>;
        emit(AuthState(status: AuthStatus.error, message: failure.message));
        return null;
      }
    } catch (error) {
      final message =
          error is AppException ? error.message : 'Unable to register';
      emit(AuthState(status: AuthStatus.error, message: message));
      return null;
    }
  }

  Future<void> reset() async {
    await logout();
    emit(const AuthState());
  }
}
