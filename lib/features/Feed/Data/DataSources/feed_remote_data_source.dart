import 'package:dio/dio.dart';
import '../../../../Core/Network/dio_client.dart';
import '../Models/post_model.dart';

abstract class FeedRemoteDataSource {
  Future<List<PostModel>> obtenerPublicaciones();
  Future<PostModel> obtenerPublicacionPorId(String id);
  Future<void> darLikePublicacion(String publicationId);
  Future<void> quitarLikePublicacion(String publicationId);
}

class FeedRemoteDataSourceImpl implements FeedRemoteDataSource {
  final DioClient _dioClient;

  FeedRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<PostModel>> obtenerPublicaciones() async {
    try {
      final response = await _dioClient.dio.get('/publications');
      
      if (response.statusCode == 200) {
        final List<dynamic> publicationsJson = response.data['data'] ?? response.data;
        return publicationsJson.map((json) => PostModel.fromApiJson(json)).toList();
      }
      
      throw Exception('Error al obtener publicaciones: ${response.statusCode}');
    } on DioException catch (e) {
      throw Exception('Error de red al obtener publicaciones: ${e.error}');
    } catch (e) {
      throw Exception('Error inesperado al obtener publicaciones: $e');
    }
  }

  @override
  Future<PostModel> obtenerPublicacionPorId(String id) async {
    try {
      final response = await _dioClient.dio.get('/publications/$id');
      
      if (response.statusCode == 200) {
        final publicationJson = response.data['data'] ?? response.data;
        return PostModel.fromApiJson(publicationJson);
      }
      
      throw Exception('Error al obtener publicación: ${response.statusCode}');
    } on DioException catch (e) {
      throw Exception('Error de red al obtener publicación: ${e.error}');
    } catch (e) {
      throw Exception('Error inesperado al obtener publicación: $e');
    }
  }

  @override
  Future<void> darLikePublicacion(String publicationId) async {
    try {
      final response = await _dioClient.dio.post('/publications/$publicationId/like');
      
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Error al dar like: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Error de red al dar like: ${e.error}');
    } catch (e) {
      throw Exception('Error inesperado al dar like: $e');
    }
  }

  @override
  Future<void> quitarLikePublicacion(String publicationId) async {
    try {
      final response = await _dioClient.dio.delete('/publications/$publicationId/like');
      
      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Error al quitar like: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Error de red al quitar like: ${e.error}');
    } catch (e) {
      throw Exception('Error inesperado al quitar like: $e');
    }
  }
}
