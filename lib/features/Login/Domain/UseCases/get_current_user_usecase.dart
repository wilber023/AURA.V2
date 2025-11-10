import 'package:aura_movil/features/Login/Domain/Entities/user_entity.dart';
import 'package:aura_movil/features/Login/Domain/Repositories/auth_repository.dart';

class GetCurrentUserUseCase {
  final AuthRepository repository;

  GetCurrentUserUseCase(this.repository);

  Future<UserEntity?> call() async {
    return await repository.getCurrentUser();
  }
}
