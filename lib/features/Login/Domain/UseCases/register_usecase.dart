import 'package:aura_movil/features/Login/Domain/Entities/user_entity.dart';
import 'package:aura_movil/features/Login/Domain/Repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<UserEntity?> call({
    required String username,
    required String email,
    required String password,
  }) async {
    if (username.isEmpty || email.isEmpty || password.isEmpty) {
      throw Exception('Todos los campos son requeridos');
    }
    return await repository.register(
      username: username,
      email: email,
      password: password,
    );
  }
}
