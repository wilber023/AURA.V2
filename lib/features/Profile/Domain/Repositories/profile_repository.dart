import '../Entities/usuario.dart';

abstract class ProfileRepository {
  Future<Usuario?> getUsuario();
}
