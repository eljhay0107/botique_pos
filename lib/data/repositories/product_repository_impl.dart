import 'package:dartz/dartz.dart';
import '../../features/products/domain/entities/product.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/domain/failures/failures.dart';
import '../../core/exceptions.dart';
import '../datasources/product_local_data_source.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDataSource local;

  ProductRepositoryImpl(this.local);

  @override
  Future<Either<Failure, List<Product>>> fetchAll() async {
    try {
      final list = await local.fetchAll();
      return Right(list); // model extends Product
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (_) {
      return Left(ServerFailure('Unknown error'));
    }
  }

  @override
  Future<Either<Failure, Product>> getById(String id) async {
    try {
      final m = await local.getById(id);
      return Right(m);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Unit>> create(Product product) async {
    try {
      final m = ProductModel(
        id: product.id,
        name: product.name,
        price: product.price,
        stock: product.stock,
        imageUrl: product.imageUrl,
        categoryId: product.categoryId,
      );
      await local.create(m);
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Unit>> update(Product product) async {
    try {
      final m = ProductModel(
        id: product.id,
        name: product.name,
        price: product.price,
        stock: product.stock,
        imageUrl: product.imageUrl,
        categoryId: product.categoryId,
      );
      await local.update(m);
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Unit>> delete(String id) async {
    try {
      await local.delete(id);
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
