import 'package:mask_detector/core/errors/failures.dart';

/// Generic result type for use cases and repositories.
/// Uses Dart 3 sealed classes for exhaustive pattern matching.
sealed class ApiResult<T> {
  const ApiResult();
}

final class Success<T> extends ApiResult<T> {
  final T data;

  const Success(this.data);
}

final class Error<T> extends ApiResult<T> {
  final Failure failure;

  const Error(this.failure);
}
