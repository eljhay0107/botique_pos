import 'package:botique_pos/features/user_account/domain/repositories/user_repository.dart';
import 'package:botique_pos/core/error/failure.dart';
import 'package:dartz/dartz.dart';

class SignOut {
  final UserRepository repository;

  SignOut(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.signOut();
  }
}
