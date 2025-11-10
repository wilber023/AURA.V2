// lib/features/Registro/Domain/Entities/registro_entity.dart

class RegistroEntity {
  final String username;
  final String password;
  final String email;
  final List<String> intereses;

  const RegistroEntity({
    required this.username,
    required this.password,
    required this.email,
    this.intereses = const [],
  });

  RegistroEntity copyWith({
    String? username,
    String? password,
    String? email,
    List<String>? intereses,
  }) {
    return RegistroEntity(
      username: username ?? this.username,
      password: password ?? this.password,
      email: email ?? this.email,
      intereses: intereses ?? this.intereses,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RegistroEntity && other.username == username;
  }

  @override
  int get hashCode => username.hashCode;
}
