// lib/features/RecuperarPassword/Domain/Repositories/recuperar_password_repository.dart

import '../Entities/recuperar_password_entity.dart';

abstract class RecuperarPasswordRepository {
  Future<RecuperarPasswordEntity> enviarEnlaceRecuperacion(String email);
}
