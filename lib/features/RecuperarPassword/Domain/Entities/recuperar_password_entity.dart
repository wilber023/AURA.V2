// lib/features/RecuperarPassword/Domain/Entities/recuperar_password_entity.dart

class RecuperarPasswordEntity {
  final String email;
  final String? username;
  final bool success;

  RecuperarPasswordEntity({
    required this.email,
    this.username,
    required this.success,
  });
}
