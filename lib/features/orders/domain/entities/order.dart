import 'package:equatable/equatable.dart';

class Order extends Equatable {
  final String id;
  final String userId;
  final String status;
  final DateTime createdAt;

  const Order({required this.id, required this.userId, required this.status, required this.createdAt});

  @override
  List<Object?> get props => [id, userId, status, createdAt];
}
