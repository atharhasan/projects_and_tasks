# API Integration with Clean Architecture

## Summary of Changes

You now have a complete clean architecture implementation for handling API requests and responses. Here's what was created:

### 1. Data Transfer Objects (DTOs)

These represent the exact API contracts and are used only in the data layer:

- `lib/features/auth/data/models/dtos/register_request_dto.dart` - Maps to: `{ username, email, password }`
- `lib/features/auth/data/models/dtos/register_response_dto.dart` - Maps from: `{ token, name, email, message }`
- `lib/features/auth/data/models/dtos/login_request_dto.dart` - Maps to: `{ email, password }`
- `lib/features/auth/data/models/dtos/login_response_dto.dart` - Maps from: `{ token, name, email, message }`

### 2. Mappers

Convert DTOs to domain entities:
- `lib/features/auth/data/mappers/auth_mapper.dart`

```dart
// Example conversion
static User fromRegisterResponseDTO(RegisterResponseDTO dto) {
  return User(
    id: dto.name,
    email: dto.email,
    name: dto.name,
    token: dto.token,
  );
}
```

### 3. Data Sources

Separate interface and implementation:

**Interface:**
```dart
abstract class AuthRemoteDataSource {
  Future<User> register({...});
  Future<User> login({...});
}
```

**Implementation:**
```dart
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthApiClient _apiClient;
  
  // Calls API → Maps DTO to Entity → Returns Entity
}
```

### 4. API Client (Retrofit)

`lib/features/auth/data/datasources/auth_api_client.dart`

```dart
@RestApi()
abstract class AuthApiClient {
  factory AuthApiClient(Dio dio, {String baseUrl}) = _AuthApiClient;

  @POST('/auth/register')
  Future<RegisterResponseDTO> register(@Body() RegisterRequestDTO request);

  @POST('/auth/login')
  Future<LoginResponseDTO> login(@Body() LoginRequestDTO request);
}
```

### 5. Repository Implementation

`lib/features/auth/data/repositories/auth_repository_impl.dart`

Coordinates between data sources and handles domain-level operations.

### 6. Domain Layer (Unchanged Interfaces)

- **Entity:** `lib/features/auth/domain/entities/user.dart` - Business model
- **Repository Interface:** `lib/features/auth/domain/repositories/auth_repository.dart` - Contract
- **Use Cases:** `lib/features/auth/domain/usecases/register.dart`, `login.dart`

### 7. Presentation Layer

**Cubit:**
```dart
class AuthCubit extends Cubit<AuthState> {
  Future<User?> registerUser(String username, String email, String password) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final user = await register(
        username: username,
        email: email,
        password: password,
      );
      emit(AuthState(status: AuthStatus.authenticated, user: user));
      return user;
    } catch (error) {
      // Handle error
    }
  }
}
```

**UI:**
- Updated `lib/features/auth/presentation/screens/register_page.dart` with username field
- Updated `lib/features/auth/presentation/screens/login_page.dart`

## Data Flow Example: Register User

```
1. User enters: username, email, password in UI
   ↓
2. RegisterPage calls: authCubit.registerUser(username, email, password)
   ↓
3. AuthCubit calls: registerUseCase(username, email, password)
   ↓
4. RegisterUseCase calls: repository.register(...)
   ↓
5. AuthRepositoryImpl calls: remoteDataSource.register(...)
   ↓
6. AuthRemoteDataSourceImpl:
   - Creates: RegisterRequestDTO(username, email, password)
   - Calls: apiClient.register(requestDTO)
   - Receives: RegisterResponseDTO
   - Converts: AuthMapper.fromRegisterResponseDTO(dto) → User Entity
   - Returns: User
   ↓
7. Repository returns: User
   ↓
8. UseCase returns: User
   ↓
9. Cubit receives User, emits: AuthState(authenticated, user)
   ↓
10. UI receives state update and navigates to projects
```

## Running Build Runner

To generate JSON serialization code:

```bash
dart run build_runner build
```

This generates `.g.dart` files for all DTOs with `@JsonSerializable()` annotation.

## Next Steps

1. **Configure API Endpoint:**
   ```dart
   // In app_dependencies.dart
   final dio = Dio(BaseOptions(
     baseUrl: 'https://your-api.com/api',
   ));
   final authApiClient = AuthApiClient(dio);
   getIt.registerSingleton(authApiClient);
   ```

2. **Update Repository Implementation:**
   Replace `InMemoryAuthRepository` with `AuthRepositoryImpl` that uses the remote data source.

3. **Add Error Handling:**
   Create custom failure classes in `lib/core/errors/failures.dart`

4. **Add Local Storage:**
   Create `AuthLocalDataSource` for caching user data

## File Generation Tips

If you get `.g.dart` generation errors:

```bash
# Clean and rebuild
flutter clean
dart run build_runner clean
dart run build_runner build
```

## Benefits of This Structure

✅ **DTOs stay in data layer** - Never exposed to domain/UI  
✅ **Mappers centralize conversions** - Single source of truth  
✅ **Easy to test** - Mock any layer  
✅ **Flexible** - Swap API ↔ Local Storage  
✅ **Scalable** - Add new endpoints easily  
✅ **Maintainable** - Clear responsibility separation
