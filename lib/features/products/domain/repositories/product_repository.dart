import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/product.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> fetchAll();
  Future<Either<Failure, Product>> getById(String id);
  Future<Either<Failure, Unit>> create(Product product);
  Future<Either<Failure, Unit>> update(Product product);
  Future<Either<Failure, Unit>> delete(String id);
}
