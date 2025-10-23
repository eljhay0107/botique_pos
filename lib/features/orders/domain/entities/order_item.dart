import 'package:equatable/equatable.dart';

class OrderItem extends Equatable {
  final String id;
  final String orderId;
  final String productId;
  final int qty;
  final double price;

  const OrderItem({required this.id, required this.orderId, required this.productId, required this.qty, required this.price});

  @override
  List<Object?> get props => [id, orderId, productId, qty, price];
}
