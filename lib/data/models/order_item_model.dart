import '../../features/orders/domain/entities/order_item.dart';

class OrderItemModel extends OrderItem {
  const OrderItemModel({required super.id, required super.orderId, required super.productId, required super.qty, required super.price});

  factory OrderItemModel.fromMap(Map<String, Object?> map) => OrderItemModel(
        id: map['id'] as String,
        orderId: map['orderId'] as String,
        productId: map['productId'] as String,
        qty: map['qty'] as int,
        price: (map['price'] as num).toDouble(),
      );

  Map<String, Object?> toMap() => {
        'id': id,
        'orderId': orderId,
        'productId': productId,
        'qty': qty,
        'price': price,
      };
}
