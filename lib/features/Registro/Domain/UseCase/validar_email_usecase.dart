// lib/features/Registro/Domain/UseCases/validar_email_usecase.dart
import '../Repositories/registro_repository.dart';
class ValidarEmailUseCase {
  final RegistroRepository repository;

  ValidarEmailUseCase(this.repository);

  Future<bool> call(String email) async {
    if (email.isEmpty) return true; // Email es opcional
    if (!email.contains('@')) return false;
    return await repository.validarEmail(email);
  }
}
