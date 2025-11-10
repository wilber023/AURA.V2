import 'package:aura_movil/features/Login/Domain/Repositories/auth_repository.dart';

class RecoverPasswordUseCase {
  final AuthRepository repository;

  RecoverPasswordUseCase(this.repository);

  Future<bool> call({required String email}) async {
    if (email.isEmpty) {
      throw Exception('El email es requerido');
    }
    return await repository.recoverPassword(email: email);
  }
}
