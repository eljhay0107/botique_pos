/// Application exceptions used in data layer.
class AppException implements Exception {
  final String message;
  final Exception? inner;

  AppException(this.message, [this.inner]);

  @override
  String toString() => 'AppException: $message${inner != null ? ' ($inner)' : ''}';
}

/// Exception for server-related failures in the data layer.
class ServerException implements Exception {
  final String message;
  ServerException(this.message);
}
