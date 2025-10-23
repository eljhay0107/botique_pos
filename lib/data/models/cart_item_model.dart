import '../../features/cart/domain/entities/cart_item.dart';

class CartItemModel extends CartItem {
  const CartItemModel({required super.id, required super.userId, required super.productId, required super.qty});

  factory CartItemModel.fromMap(Map<String, Object?> map) => CartItemModel(
        id: map['id'] as String,
        userId: map['userId'] as String,
        productId: map['productId'] as String,
        qty: map['qty'] as int,
      );

  Map<String, Object?> toMap() => {
        'id': id,
        'userId': userId,
        'productId': productId,
        'qty': qty,
      };
}
