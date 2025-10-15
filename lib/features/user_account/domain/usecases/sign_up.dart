import 'package:botique_pos/features/user_account/domain/repositories/user_repository.dart';
import 'package:botique_pos/core/error/failure.dart';
import 'package:dartz/dartz.dart';

class SignUp {
  final UserRepository repository;

  SignUp(this.repository);

  Future<Either<Failure, dynamic>> call(String name, String email, String password, {String? phone, role}) async {
    return await repository.signUp(name, email, password, phone: phone);
  }
}
