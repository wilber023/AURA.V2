// lib/features/Registro/Domain/UseCases/validar_username_usecase.dart
import '../Repositories/registro_repository.dart';
class ValidarUsernameUseCase {
  final RegistroRepository repository;

  ValidarUsernameUseCase(this.repository);

  Future<bool> call(String username) async {
    if (username.isEmpty || username.length < 3) {
      return false;
    }
    return await repository.validarUsername(username);
  }
}
