import 'package:equatable/equatable.dart';

/// Roles used in the MVP: admin (owner), staff (cashier), client (customer)
enum UserRole { admin, staff, client }

class User extends Equatable {
  /// Unique id for the user (e.g. Firebase UID or local UUID)
  final String? id;
  final String name;
  final String email;
  final String? phone;

  /// Role used for authorization (defaults to client)
  final UserRole role;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  const User({
    this.id,
    required this.name,
    required this.email,
    this.phone,
    this.role = UserRole.client,
    this.createdAt,
    this.updatedAt,
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    UserRole? role,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [id, name, email, phone, role, createdAt, updatedAt];
}
