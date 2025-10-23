import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

/// Sqflite-backed AppDatabase implementation.
class AppDatabase {
  AppDatabase._();
  static final AppDatabase instance = AppDatabase._();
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
        // USERS (simplified local auth)
        await db.execute('''
          CREATE TABLE users (
            id TEXT PRIMARY KEY,
            email TEXT UNIQUE,
            password TEXT,
            displayName TEXT,
            photoUrl TEXT,
            role TEXT
          );
        ''');

        // PRODUCTS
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

        // CART
        await db.execute('''
          CREATE TABLE cart_items (
            id TEXT PRIMARY KEY,
            userId TEXT NOT NULL,
            productId TEXT NOT NULL,
            qty INTEGER NOT NULL
          );
        ''');

        // ORDERS
        await db.execute('''
          CREATE TABLE orders (
            id TEXT PRIMARY KEY,
            userId TEXT NOT NULL,
            status TEXT NOT NULL,
            createdAt TEXT NOT NULL
          );
        ''');

        await db.execute('''
          CREATE TABLE order_items (
            id TEXT PRIMARY KEY,
            orderId TEXT NOT NULL,
            productId TEXT NOT NULL,
            qty INTEGER NOT NULL,
            price REAL NOT NULL
          );
        ''');
      },
    );
  }
}
