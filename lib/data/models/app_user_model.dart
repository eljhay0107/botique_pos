import '../../features/user_account/domain/entities/user.dart';

class AppUserModel extends User {
  const AppUserModel({
    String? id,
    required String name,
    required String email,
    String? phone,
    UserRole role = UserRole.client,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super(
          id: id,
          name: name,
          email: email,
          phone: phone,
          role: role,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory AppUserModel.fromMap(Map<String, Object?> map) => AppUserModel(
        id: map['id'] as String?,
        name: map['name'] as String,
        email: map['email'] as String,
        phone: map['phone'] as String?,
        // role stored as string
        role: map['role'] != null
            ? UserRole.values.firstWhere((r) => r.toString() == map['role'])
            : UserRole.client,
        createdAt: map['createdAt'] != null ? DateTime.parse(map['createdAt'] as String) : null,
        updatedAt: map['updatedAt'] != null ? DateTime.parse(map['updatedAt'] as String) : null,
      );

  Map<String, Object?> toMap() => {
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
        'role': role.toString(),
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}
