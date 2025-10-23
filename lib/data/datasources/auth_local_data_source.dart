import 'package:sqflite/sqflite.dart';
import '../../core/db/sqflite_app_database.dart';
import '../../core/exceptions.dart';
import '../models/app_user_model.dart';

abstract class AuthLocalDataSource {
  Future<AppUserModel?> signIn(String email, String password);
  Future<AppUserModel> signUp(AppUserModel m);
  Future<AppUserModel?> getById(String id);
  Future<void> signOut();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  Future<Database> get _db async => AppDatabase.instance.database;

  @override
  Future<AppUserModel?> signIn(String email, String password) async {
    try {
      final rows = await (await _db).query('users', where: 'email = ? AND password = ?', whereArgs: [email, password], limit: 1);
      if (rows.isEmpty) return null;
      return AppUserModel.fromMap(rows.first);
    } catch (e) {
      throw ServerException('Sign-in failed: $e');
    }
  }

  @override
  Future<AppUserModel> signUp(AppUserModel m) async {
    try {
      await (await _db).insert('users', m.toMap());
      return m;
    } catch (e) {
      throw ServerException('Sign-up failed: $e');
    }
  }

  @override
  Future<AppUserModel?> getById(String id) async {
    try {
      final rows = await (await _db).query('users', where: 'id = ?', whereArgs: [id], limit: 1);
      if (rows.isEmpty) return null;
      return AppUserModel.fromMap(rows.first);
    } catch (e) {
      throw ServerException('Get user failed: $e');
    }
  }

  @override
  Future<void> signOut() async {
    // local no-op for now
    return;
  }
}
