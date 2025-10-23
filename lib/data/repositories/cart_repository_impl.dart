import 'package:dartz/dartz.dart';
import '../../features/cart/domain/entities/cart_item.dart';
import '../../core/error/failure.dart';
import '../../core/exceptions.dart';
import '../datasources/cart_local_data_source.dart';
import '../models/cart_item_model.dart';

class CartRepositoryImpl {
  final CartLocalDataSource local;
  CartRepositoryImpl(this.local);

  Future<Either<Failure, Unit>> addItem(String userId, String productId, int qty) async {
    try {
      await local.addItem(userId, productId, qty);
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, List<CartItem>>> fetchCart(String userId) async {
    try {
      final items = await local.fetchCart(userId);
      return Right(items);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, Unit>> updateQty(String itemId, int qty) async {
    try {
      await local.updateQty(itemId, qty);
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, Unit>> removeItem(String itemId) async {
    try {
      await local.removeItem(itemId);
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, Unit>> clear(String userId) async {
    try {
      await local.clear(userId);
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
