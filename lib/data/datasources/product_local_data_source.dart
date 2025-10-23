import 'package:sqflite/sqflite.dart';
import '../../core/db/sqflite_app_database.dart';
import '../../core/exceptions.dart';
import '../models/product_model.dart';

abstract class ProductLocalDataSource {
  Future<List<ProductModel>> fetchAll();
  Future<ProductModel> getById(String id);
  Future<void> create(ProductModel model);
  Future<void> update(ProductModel model);
  Future<void> delete(String id);
}

class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  Future<Database> get _db async => AppDatabase.instance.database;

  @override
  Future<List<ProductModel>> fetchAll() async {
    try {
      final rows = await (await _db).query('products', orderBy: 'name ASC');
      return rows.map((m) => ProductModel.fromMap(m)).toList();
    } catch (e) {
      throw ServerException('Fetch products failed: $e');
    }
  }

  @override
  Future<ProductModel> getById(String id) async {
    try {
      final rows = await (await _db).query('products', where: 'id = ?', whereArgs: [id], limit: 1);
      if (rows.isEmpty) throw ServerException('Product not found');
      return ProductModel.fromMap(rows.first);
    } catch (e) {
      throw ServerException('Get product failed: $e');
    }
  }

  @override
  Future<void> create(ProductModel model) async {
    try {
      await (await _db).insert('products', model.toMap(), conflictAlgorithm: ConflictAlgorithm.rollback);
    } catch (e) {
      throw ServerException('Create product failed: $e');
    }
  }

  @override
  Future<void> update(ProductModel model) async {
    try {
      await (await _db).update('products', model.toMap(), where: 'id = ?', whereArgs: [model.id]);
    } catch (e) {
      throw ServerException('Update product failed: $e');
    }
  }

  @override
  Future<void> delete(String id) async {
    try {
      await (await _db).delete('products', where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      throw ServerException('Delete product failed: $e');
    }
  }
}
