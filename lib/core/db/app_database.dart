import 'dart:async';

/// Minimal placeholder for an app database.
/// Replace with sqflite, sembast, drift, or your chosen DB implementation.
class AppDatabase {
  AppDatabase._privateConstructor();
  static final AppDatabase instance = AppDatabase._privateConstructor();

  /// Placeholder for the native DB connection object.
  dynamic _db;

  /// Opens the underlying database connection.
  Future<void> open() async {
    // TODO: implement DB open (e.g. using sqflite openDatabase)
  }

  /// Closes the underlying database connection.
  Future<void> close() async {
    // TODO: implement DB close
  }

  /// Exposes the raw DB handle for callers that need it.
  dynamic get raw => _db;
}
