import 'package:dartz/dartz.dart';
import '../../features/user_account/domain/entities/user.dart';
import '../../core/exceptions.dart';
import '../../core/error/failure.dart';
import '../datasources/auth_local_data_source.dart';
import '../models/app_user_model.dart';

class AuthRepositoryImpl {
  final AuthLocalDataSource local;
  AuthRepositoryImpl(this.local);

  Future<Either<Failure, AppUserModel?>> signIn(String email, String password) async {
    try {
      final user = await local.signIn(email, password);
      if (user == null) return const Right(null);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, AppUserModel>> signUp(AppUserModel m) async {
    try {
      final user = await local.signUp(m);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, AppUserModel?>> getById(String id) async {
    try {
      final u = await local.getById(id);
      return Right(u);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, Unit>> signOut() async {
    try {
      await local.signOut();
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
