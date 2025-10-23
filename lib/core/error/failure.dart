import 'package:equatable/equatable.dart';

/// Simple Failure class for domain errors.
abstract class Failure extends Equatable {
  /// Human-friendly message describing the failure.
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure(String message) : super(message);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(String message) : super(message);
}
