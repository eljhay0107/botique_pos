import 'package:botique_pos/features/user_account/domain/repositories/user_repository.dart';
import 'package:botique_pos/core/error/failure.dart';
import 'package:dartz/dartz.dart';

class SignIn {
  final UserRepository repository;

  SignIn(this.repository);

  Future<Either<Failure, dynamic>> call(String email, String password) async {
    return await repository.signIn(email, password);
  }
}
