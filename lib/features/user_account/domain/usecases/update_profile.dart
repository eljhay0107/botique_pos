import 'package:botique_pos/features/user_account/domain/repositories/user_repository.dart';
import 'package:botique_pos/features/user_account/domain/entities/user.dart';
import 'package:botique_pos/core/error/failure.dart';
import 'package:dartz/dartz.dart';

class UpdateProfile {
  final UserRepository repository;

  UpdateProfile(this.repository);

  Future<Either<Failure, dynamic>> call(User user) async {
    return await repository.updateProfile(user);
  }
}
