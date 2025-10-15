import 'package:botique_pos/features/user_account/domain/entities/user.dart';
import 'package:botique_pos/core/error/failure.dart';
import 'package:dartz/dartz.dart';

/// Repository interface for user-related operations.
abstract class UserRepository {
  /// Sign in an existing user with Firebase Auth.
  Future<Either<Failure, User>> signIn(String email, String password);

  /// Sign up a new user.
  Future<Either<Failure, User>> signUp(String name, String email, String password, {String? phone, UserRole role = UserRole.client});

  /// Sign out current user.
  Future<Either<Failure, void>> signOut();

  /// Get currently authenticated user, if any.
  Future<Either<Failure, User?>> getCurrentUser();

  /// Get user by id.
  Future<Either<Failure, User>> getUserById(String id);

  /// Update profile fields for a user.
  Future<Either<Failure, User>> updateProfile(User user);
}
