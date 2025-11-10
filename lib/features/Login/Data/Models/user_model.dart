// lib/features/Login/Data/Models/user_model.dart

import '../../Domain/Entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.username,
    super.email,
    super.lastLogin,
    super.accessToken,
    super.refreshToken,
    super.id,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String?,
      username: json['username'] as String,
      email: json['email'] as String?,
      lastLogin: json['lastLogin'] != null
          ? DateTime.parse(json['lastLogin'] as String)
          : null,
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'lastLogin': lastLogin?.toIso8601String(),
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    };
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      username: username,
      email: email,
      lastLogin: lastLogin,
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      username: entity.username,
      email: entity.email,
      lastLogin: entity.lastLogin,
      accessToken: entity.accessToken,
      refreshToken: entity.refreshToken,
    );
  }

  // Factory method para respuesta de login con tokens
  factory UserModel.fromLoginResponse(Map<String, dynamic> json) {
    final userData = json['user'] ?? json;
    return UserModel(
      id: userData['id']?.toString(),
      username: userData['username'] as String,
      email: userData['email'] as String?,
      lastLogin: DateTime.now(),
      accessToken: json['access_token'] ?? json['token'],
      refreshToken: json['refresh_token'],
    );
  }
}
