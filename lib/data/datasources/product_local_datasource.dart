import 'package:sqflite/sqflite.dart';
import '../../core/db/app_database_adapter.dart';
import '../models/product_model.dart';

class ProductLocalDatasource {
  final AppDatabaseAdapter dbAdapter;
  ProductLocalDatasource(this.dbAdapter);

  Future<List<ProductModel>> fetchAll() async {
    final database = await dbAdapter.database;
    final rows = await database.query('products');
    return rows.map((r) => ProductModel.fromMap(r)).toList();
  }

  Future<ProductModel?> getById(String id) async {
    final database = await dbAdapter.database;
    final rows = await database.query('products', where: 'id = ?', whereArgs: [id]);
    if (rows.isEmpty) return null;
    return ProductModel.fromMap(rows.first);
  }

  Future<void> create(ProductModel product) async {
    final database = await dbAdapter.database;
    await database.insert('products', product.toMap());
  }

  Future<void> update(ProductModel product) async {
    final database = await dbAdapter.database;
    await database.update('products', product.toMap(), where: 'id = ?', whereArgs: [product.id]);
  }

  Future<void> delete(String id) async {
    final database = await dbAdapter.database;
    await database.delete('products', where: 'id = ?', whereArgs: [id]);
  }
}
