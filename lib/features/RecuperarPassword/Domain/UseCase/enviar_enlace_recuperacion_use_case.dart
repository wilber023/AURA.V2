// lib/features/RecuperarPassword/Domain/UseCase/enviar_enlace_recuperacion_use_case.dart

import '../Entities/recuperar_password_entity.dart';
import '../Repositories/recuperar_password_repository.dart';

class EnviarEnlaceRecuperacionUseCase {
  final RecuperarPasswordRepository repository;

  EnviarEnlaceRecuperacionUseCase(this.repository);

  Future<RecuperarPasswordEntity> call(String email) async {
    return await repository.enviarEnlaceRecuperacion(email);
  }
}
