import '../Entities/usuario.dart';
import '../Repositories/profile_repository.dart';

class GetUsuarioUseCase {
  final ProfileRepository repository;

  GetUsuarioUseCase(this.repository);

  Future<Usuario?> execute() {
    return repository.getUsuario();
  }
}
