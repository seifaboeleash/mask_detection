/// Base failure class for typed error handling across layers.
abstract class Failure {
  final String message;

  const Failure(this.message);
}

/// Failure originating from server/API errors (4xx, 5xx, unexpected responses).
class ServerFailure extends Failure {
  final int? statusCode;

  const ServerFailure(super.message, {this.statusCode});
}

/// Failure originating from network connectivity issues.
class NetworkFailure extends Failure {
  // ignore: use_super_parameters — base class uses positional param
  const NetworkFailure([
    String message = 'No internet connection. Please check your network.',
  ]) : super(message);
}
