
import '../Entities/crear_post_params.dart';

abstract class CrearPostRepository {
  // En tu lógica, "publicar" crea un Map y lo devuelve.
  // Así que este método devolverá ese Map.
  Future<Map<String, dynamic>> crearPost(CrearPostParams params);
}
