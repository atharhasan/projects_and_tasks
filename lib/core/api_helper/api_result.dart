abstract class ApiResult<T> {
  const ApiResult();

  factory ApiResult.success(T data) = Success<T>;
  factory ApiResult.failure(String message) = Failure<T>;
}

class Success<T> extends ApiResult<T> {
  const Success(this.data) : super();

  final T data;
}

class Failure<T> extends ApiResult<T> {
  const Failure(this.message) : super();

  final String message;
}