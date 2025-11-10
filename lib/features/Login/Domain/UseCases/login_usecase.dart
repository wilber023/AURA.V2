import '../Entities/user_entity.dart';
import '../Repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<UserEntity?> call({
    required String username,
    required String password,
  }) async {
    if (username.isEmpty || password.isEmpty) {
      throw Exception('Usuario y contraseña son requeridos');
    }
    return await repository.login(username: username, password: password);
  }
}
