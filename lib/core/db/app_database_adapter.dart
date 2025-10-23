import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

/// Adapter that exposes a `database` getter and manages an sqflite DB.
class AppDatabaseAdapter {
  AppDatabaseAdapter._();
  static final AppDatabaseAdapter instance = AppDatabaseAdapter._();
  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _init();
    return _db!;
  }

  Future<Database> _init() async {
    final Directory dir = await getApplicationDocumentsDirectory();
    final path = p.join(dir.path, 'botique_pos.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE products (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            price REAL NOT NULL,
            stock INTEGER NOT NULL,
            imageUrl TEXT,
            categoryId TEXT
          );
        ''');
      },
    );
  }
}
