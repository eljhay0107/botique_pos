import '../../features/orders/domain/entities/order.dart';

class OrderModel extends Order {
  const OrderModel({required super.id, required super.userId, required super.status, required super.createdAt});

  factory OrderModel.fromMap(Map<String, Object?> map) => OrderModel(
        id: map['id'] as String,
        userId: map['userId'] as String,
        status: map['status'] as String,
        createdAt: DateTime.parse(map['createdAt'] as String),
      );

  Map<String, Object?> toMap() => {
        'id': id,
        'userId': userId,
        'status': status,
        'createdAt': createdAt.toIso8601String(),
      };
}
