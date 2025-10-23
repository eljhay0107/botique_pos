import 'package:sqflite/sqflite.dart';
import '../../core/db/sqflite_app_database.dart';
import '../../core/exceptions.dart';
import '../models/order_model.dart';
import '../models/order_item_model.dart';

class OrdersLocalDataSource {
  Future<Database> get _db async => AppDatabase.instance.database;

  Future<void> createOrder(OrderModel order, List<OrderItemModel> items) async {
    final db = await _db;
    try {
      await db.transaction((txn) async {
        await txn.insert('orders', order.toMap());
        for (final it in items) {
          await txn.insert('order_items', it.toMap());
        }
      });
    } catch (e) {
      throw ServerException('Create order failed: $e');
    }
  }

  Future<OrderModel?> getById(String orderId) async {
    try {
      final rows = await (await _db).query('orders', where: 'id = ?', whereArgs: [orderId], limit: 1);
      if (rows.isEmpty) return null;
      return OrderModel.fromMap(rows.first);
    } catch (e) {
      throw ServerException('Get order failed: $e');
    }
  }

  Future<List<OrderModel>> fetchByUser(String userId) async {
    try {
      final rows = await (await _db).query('orders', where: 'userId = ?', whereArgs: [userId], orderBy: 'createdAt DESC');
      return rows.map((r) => OrderModel.fromMap(r)).toList();
    } catch (e) {
      throw ServerException('Fetch orders failed: $e');
    }
  }

  Future<void> updateStatus(String orderId, String status) async {
    try {
      await (await _db).update('orders', {'status': status}, where: 'id = ?', whereArgs: [orderId]);
    } catch (e) {
      throw ServerException('Update status failed: $e');
    }
  }
}
