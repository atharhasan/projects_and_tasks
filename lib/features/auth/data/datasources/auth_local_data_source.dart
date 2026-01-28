import '../../../../core/storage/secure_storage_service.dart';

class AuthLocalDataSource {
  AuthLocalDataSource({required this.secureStorage});

  final SecureStorageService secureStorage;

  static const _tokenKey = 'auth_token';
  static const _userNameKey = 'auth_user_name';
  static const _emailKey = 'auth_user_email';
  static const _userIdKey = 'auth_user_id';

  Future<void> cacheAuthData({
    required String token,
    required String userId,
    required String userName,
    required String email,
  }) async {
    await secureStorage.writeString(_tokenKey, token);
    await secureStorage.writeString(_userIdKey, userId);
    await secureStorage.writeString(_userNameKey, userName);
    await secureStorage.writeString(_emailKey, email);
  }

  Future<String?> getToken() async {
    return secureStorage.readString(_tokenKey);
  }

  Future<String?> getUserId() async {
    return secureStorage.readString(_userIdKey);
  }

  Future<String?> getUserName() async {
    return secureStorage.readString(_userNameKey);
  }

  Future<String?> getEmail() async {
    return secureStorage.readString(_emailKey);
  }

  Future<void> clear() async {
    await secureStorage.delete(_tokenKey);
    await secureStorage.delete(_userIdKey);
    await secureStorage.delete(_userNameKey);
    await secureStorage.delete(_emailKey);
  }
}
