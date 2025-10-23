import 'package:equatable/equatable.dart';

class CartItem extends Equatable {
  final String id;
  final String userId;
  final String productId;
  final int qty;

  const CartItem({required this.id, required this.userId, required this.productId, required this.qty});

  @override
  List<Object?> get props => [id, userId, productId, qty];
}
