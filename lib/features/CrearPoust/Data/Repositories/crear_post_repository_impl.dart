import 'package:aura_movil/features/CrearPoust/Domian/Entities/crear_post_params.dart';
import 'package:aura_movil/features/CrearPoust/Domian/Repositories/crear_post_repository.dart';
import '../DataSources/crear_post_remote_data_source.dart';

class CrearPostRepositoryImpl implements CrearPostRepository {
  final CrearPostRemoteDataSource _remoteDataSource;

  CrearPostRepositoryImpl(this._remoteDataSource);

  @override
  Future<Map<String, dynamic>> crearPost(CrearPostParams params) async {
    try {
      // Llamar al API real para crear la publicación
      final publicacionCreada = await _remoteDataSource.crearPublicacion(params);
      
      // Adaptar la respuesta de la API al formato esperado por la UI existente
      return _adaptarRespuestaAPI(publicacionCreada, params);
    } catch (e) {
      throw Exception('Error al crear la publicación: $e');
    }
  }

  Map<String, dynamic> _adaptarRespuestaAPI(Map<String, dynamic> apiResponse, CrearPostParams params) {
    // Convertir la respuesta de la API al formato que espera la UI existente
    return {
      'id': apiResponse['id']?.toString() ?? DateTime.now().millisecondsSinceEpoch.toString(),
      'usuario': apiResponse['author_name'] ?? 'Tú',
      'avatar': apiResponse['author_avatar'] ?? '👤',
      'tiempo': _formatearTiempo(apiResponse['created_at']),
      'contenido': apiResponse['content'] ?? params.contenido,
      'imagen': apiResponse['image_urls']?.isNotEmpty == true ? apiResponse['image_urls'][0] : params.imagen?.path,
      'likes': apiResponse['likes_count'] ?? 0,
      'comentarios': apiResponse['comments_count'] ?? 0,
      'ubicacion': params.compartirUbicacion ? 'Tuxtla, Chiapas' : null,
      'categoria': params.audiencia,
      'liked': apiResponse['is_liked_by_current_user'] ?? false,
    };
  }

  String _formatearTiempo(String? createdAt) {
    if (createdAt == null) return 'Ahora';
    
    try {
      final fecha = DateTime.parse(createdAt);
      final ahora = DateTime.now();
      final diferencia = ahora.difference(fecha);
      
      if (diferencia.inMinutes < 1) {
        return 'Ahora';
      } else if (diferencia.inMinutes < 60) {
        return '${diferencia.inMinutes}m';
      } else if (diferencia.inHours < 24) {
        return '${diferencia.inHours}h';
      } else {
        return '${diferencia.inDays}d';
      }
    } catch (e) {
      return 'Ahora';
    }
  }
}
