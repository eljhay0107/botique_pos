import 'package:sqflite/sqflite.dart';
import '../../core/db/sqflite_app_database.dart';
import '../../core/exceptions.dart';
import '../models/cart_item_model.dart';

class CartLocalDataSource {
  Future<Database> get _db async => AppDatabase.instance.database;

  Future<void> addItem(String userId, String productId, int qty) async {
    try {
      final id = DateTime.now().microsecondsSinceEpoch.toString();
      await (await _db).insert('cart_items', {'id': id, 'userId': userId, 'productId': productId, 'qty': qty});
    } catch (e) {
      throw ServerException('Add item failed: $e');
    }
  }

  Future<List<CartItemModel>> fetchCart(String userId) async {
    try {
      final rows = await (await _db).query('cart_items', where: 'userId = ?', whereArgs: [userId]);
      return rows.map((r) => CartItemModel.fromMap(r)).toList();
    } catch (e) {
      throw ServerException('Fetch cart failed: $e');
    }
  }

  Future<void> updateQty(String itemId, int qty) async {
    try {
      await (await _db).update('cart_items', {'qty': qty}, where: 'id = ?', whereArgs: [itemId]);
    } catch (e) {
      throw ServerException('Update qty failed: $e');
    }
  }

  Future<void> removeItem(String itemId) async {
    try {
      await (await _db).delete('cart_items', where: 'id = ?', whereArgs: [itemId]);
    } catch (e) {
      throw ServerException('Remove item failed: $e');
    }
  }

  Future<void> clear(String userId) async {
    try {
      await (await _db).delete('cart_items', where: 'userId = ?', whereArgs: [userId]);
    } catch (e) {
      throw ServerException('Clear cart failed: $e');
    }
  }
}
