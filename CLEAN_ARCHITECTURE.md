# Clean Architecture Guide for API Integration

## Overview
This document explains how to handle API requests and responses following clean architecture principles.

## Layer Structure

```
Data Layer
├── DTOs (Data Transfer Objects)  - External API contracts
├── Mappers                        - Convert DTOs ↔ Entities
├── DataSources                    - API clients & local storage
└── Repositories (Implementation)  - Combine all data sources

Domain Layer
├── Entities                       - Business logic models
├── Repositories (Interfaces)      - Data access contracts
└── UseCases                       - Business logic

Presentation Layer
├── Cubits/BLoCs                   - State management
└── UI                             - Widgets
```

## Request/Response Flow

### Register Example

```
API Request/Response
↓
RegisterRequestDTO ← Maps from → Form inputs
RegisterResponseDTO → Maps to → User Entity
↓
Repository (via DataSource)
↓
UseCase
↓
Cubit
↓
UI (BlocBuilder/BlocListener)
```

## File Structure for Auth Feature

```
lib/features/auth/
├── data/
│   ├── datasources/
│   │   ├── auth_api_client.dart       (Retrofit client)
│   │   └── auth_remote_data_source.dart (Interface & Implementation)
│   ├── mappers/
│   │   └── auth_mapper.dart            (DTO → Entity conversions)
│   ├── models/
│   │   ├── dtos/
│   │   │   ├── register_request_dto.dart
│   │   │   ├── register_response_dto.dart
│   │   │   ├── login_request_dto.dart
│   │   │   └── login_response_dto.dart
│   │   └── user_model.dart             (Entity subclass with password)
│   └── repositories/
│       ├── auth_repository_impl.dart   (Repository implementation)
│       └── in_memory_auth_repository.dart (For testing)
├── domain/
│   ├── entities/
│   │   └── user.dart                   (Pure business entity)
│   ├── repositories/
│   │   └── auth_repository.dart        (Repository interface)
│   └── usecases/
│       ├── login.dart
│       └── register.dart
└── presentation/
    ├── cubit/
    │   └── auth_cubit.dart             (State management)
    └── screens/
        ├── login_page.dart
        └── register_page.dart
```

## Key Concepts

### 1. DTOs (Data Transfer Objects)
- Represent the exact API contract
- Have JSON serialization/deserialization
- Live in the data layer only
- Never exposed to domain/presentation layers

```dart
// Example: RegisterRequestDTO
@JsonSerializable()
class RegisterRequestDTO {
  final String username;
  final String email;
  final String password;
  
  // Auto-generated JSON methods via json_serializable
  Map<String, dynamic> toJson() => _$RegisterRequestDTOToJson(this);
  factory RegisterRequestDTO.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestDTOFromJson(json);
}
```

### 2. Entities
- Pure business models
- No dependency on external frameworks
- Immutable and represent business logic
- Only contain fields needed for business logic

```dart
// Example: User Entity
class User {
  const User({
    required this.id,
    required this.email,
    this.name,
    this.token,
  });

  final String id;
  final String email;
  final String? name;
  final String? token;
}
```

### 3. Mappers
- Convert between DTOs and Entities
- One-way conversion (DTO → Entity)
- Centralized transformation logic
- No business logic

```dart
// Example: AuthMapper
class AuthMapper {
  static User fromRegisterResponseDTO(RegisterResponseDTO dto) {
    return User(
      id: dto.name,
      email: dto.email,
      name: dto.name,
      token: dto.token,
    );
  }
}
```

### 4. Data Sources
- Interfaces define contracts
- Implementations handle API calls
- Use mappers to convert to entities
- Return domain entities only

```dart
// Interface
abstract class AuthRemoteDataSource {
  Future<User> register({
    required String username,
    required String email,
    required String password,
  });
}

// Implementation
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthApiClient _apiClient;

  @override
  Future<User> register({...}) async {
    final request = RegisterRequestDTO(...);
    final response = await _apiClient.register(request);
    return AuthMapper.fromRegisterResponseDTO(response);
  }
}
```

### 5. Repositories
- Implement domain interfaces
- Coordinate between data sources
- Handle errors and conversions
- Return domain entities

```dart
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  @override
  Future<User> register({...}) async {
    return await remoteDataSource.register(...);
  }
}
```

### 6. Use Cases
- Single responsibility (one business operation)
- Call repository with necessary parameters
- Return domain entities
- Handle domain-level errors

```dart
class RegisterUseCase {
  final AuthRepository repository;

  Future<User> call({
    required String username,
    required String email,
    required String password,
  }) {
    return repository.register(
      username: username,
      email: email,
      password: password,
    );
  }
}
```

### 7. Cubits (State Management)
- Consume use cases
- Manage UI state (loading, success, error)
- Emit state changes
- Handle user actions

```dart
class AuthCubit extends Cubit<AuthState> {
  final RegisterUseCase register;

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
      emit(AuthState(status: AuthStatus.error, message: error.toString()));
      return null;
    }
  }
}
```

## Dependency Injection Setup

Use GetIt to register all dependencies:

```dart
void setupDependencies() {
  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: getIt()),
  );

  // Use Cases
  getIt.registerLazySingleton(() => RegisterUseCase(getIt()));

  // Cubits (factory because they have state)
  getIt.registerFactory(() => AuthCubit(register: getIt()));
}
```

## JSON Serialization

Generate files with:
```bash
dart run build_runner build
```

This generates `.g.dart` files for:
- `*_request_dto.dart` → `*_request_dto.g.dart`
- `*_response_dto.dart` → `*_response_dto.g.dart`

## Error Handling

Create custom exceptions in domain layer:

```dart
// lib/core/errors/failures.dart
abstract class Failure {
  final String message;
  Failure(this.message);
}

class ServerFailure extends Failure {
  ServerFailure(String message) : super(message);
}

class NetworkFailure extends Failure {
  NetworkFailure(String message) : super(message);
}
```

## Testing

- Mock repositories in unit tests
- Use in-memory data sources for integration tests
- Test mappers independently
- Test cubits with fake use cases

## Benefits of This Approach

1. **Separation of Concerns** - Each layer has clear responsibility
2. **Testability** - Easy to mock dependencies
3. **Reusability** - Use cases can be reused across UI
4. **Flexibility** - Easy to swap implementations (API ↔ Local Storage)
5. **Maintainability** - Changes in API don't affect business logic
6. **Scalability** - Scales well as app grows
