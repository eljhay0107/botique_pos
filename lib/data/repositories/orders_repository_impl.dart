import 'package:dartz/dartz.dart';
import '../../core/error/failure.dart';
import '../../core/exceptions.dart';
import '../datasources/orders_local_data_source.dart';
import '../models/order_model.dart';
import '../models/order_item_model.dart';

class OrdersRepositoryImpl {
  final OrdersLocalDataSource local;
  OrdersRepositoryImpl(this.local);

  Future<Either<Failure, Unit>> createOrder(OrderModel order, List<OrderItemModel> items) async {
    try {
      await local.createOrder(order, items);
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, OrderModel?>> getById(String orderId) async {
    try {
      final o = await local.getById(orderId);
      return Right(o);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, List<OrderModel>>> fetchByUser(String userId) async {
    try {
      final list = await local.fetchByUser(userId);
      return Right(list);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, Unit>> updateStatus(String orderId, String status) async {
    try {
      await local.updateStatus(orderId, status);
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
