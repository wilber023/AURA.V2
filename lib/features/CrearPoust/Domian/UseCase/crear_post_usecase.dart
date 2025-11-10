import '../Entities/crear_post_params.dart';
import '../Repositories/crear_post_repository.dart';

class CrearPostUseCase {
  final CrearPostRepository repository;

  CrearPostUseCase(this.repository);

  // El UseCase valida y luego pide al repo que "cree" el post.
  Future<Map<String, dynamic>?> execute(CrearPostParams params) async {
    // 1. Validación (lógica movida desde el método _publicar)
    if (params.contenido.isEmpty && params.imagen == null) {
      // Retorna null o lanza una excepción para que el Provider la maneje
      return null;
    }

    // 2. Llamar al Repositorio
    // El repositorio se encargará de crear el Map, tal como lo hacía tu lógica original.
    return await repository.crearPost(params);
  }
}
