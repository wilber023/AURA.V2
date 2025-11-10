// lib/features/Registro/Domain/Repositories/registro_repository.dart


import '../Entities/interes_entity.dart';

abstract class RegistroRepository {
  Future<bool> registrarUsuario({
    required String username,
    required String password,
    required String email,
  });

  Future<bool> completarRegistro({
    required String username,
    required List<String> intereses,
  });

  Future<List<InteresEntity>> obtenerInteresesDisponibles();

  Future<bool> validarUsername(String username);

  Future<bool> validarEmail(String email);
}
