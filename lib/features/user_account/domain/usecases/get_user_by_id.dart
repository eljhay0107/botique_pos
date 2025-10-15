import 'package:botique_pos/features/user_account/domain/repositories/user_repository.dart';
import 'package:botique_pos/core/error/failure.dart';
import 'package:dartz/dartz.dart';

class GetUserById {
  final UserRepository repository;

  GetUserById(this.repository);

  Future<Either<Failure, dynamic>> call(String id) async {
    return await repository.getUserById(id);
  }
}
