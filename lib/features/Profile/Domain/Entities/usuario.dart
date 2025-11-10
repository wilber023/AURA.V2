// lib/features/Profile/Domain/Entities/usuario.dart
// (Este es tu modelo 'Usuario' que antes estaba en 'lib/models/usuario.dart')

class Usuario {
  final String id;
  final String username;
  final String email;
  // ...otros campos...

  Usuario({
    required this.id,
    required this.username,
    required this.email,
    // ...
  });
}
