// lib/features/Registro/Domain/UseCases/registrar_usuario_usecase.dart

import '../Repositories/registro_repository.dart';

class RegistrarUsuarioUseCase {
  final RegistroRepository repository;

  RegistrarUsuarioUseCase(this.repository);

  Future<bool> call({
    required String username,
    required String password,
    required String email,
  }) async {
    if (username.isEmpty || password.isEmpty) {
      throw Exception('Usuario y contraseña son requeridos');
    }

    if (username.length < 3) {
      throw Exception('El usuario debe tener al menos 3 caracteres');
    }

    if (password.length < 6) {
      throw Exception('La contraseña debe tener al menos 6 caracteres');
    }

    if (email.isNotEmpty && !email.contains('@')) {
      throw Exception('Email inválido');
    }

    return await repository.registrarUsuario(
      username: username,
      password: password,
      email: email,
    );
  }
}

