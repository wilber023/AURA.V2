// lib/features/Login/Domain/Repositories/auth_repository.dart

import '../Entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity?> login({
    required String username,
    required String password,
  });

  Future<UserEntity?> register({
    required String username,
    required String email,
    required String password,
  });

  Future<void> logout();

  Future<UserEntity?> getCurrentUser();

  Future<bool> recoverPassword({
    required String email,
  });

  Future<bool> isAuthenticated();
}
