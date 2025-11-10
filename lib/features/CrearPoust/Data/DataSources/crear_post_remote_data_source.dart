import 'package:dio/dio.dart';
import '../../../../Core/Network/dio_client.dart';
import '../../Domian/Entities/crear_post_params.dart';

abstract class CrearPostRemoteDataSource {
  Future<Map<String, dynamic>> crearPublicacion(CrearPostParams params);
}

class CrearPostRemoteDataSourceImpl implements CrearPostRemoteDataSource {
  final DioClient _dioClient;

  CrearPostRemoteDataSourceImpl(this._dioClient);

  @override
  Future<Map<String, dynamic>> crearPublicacion(CrearPostParams params) async {
    try {
      final requestData = {
        'content': params.contenido,
        'image_urls': params.imagen != null ? [params.imagen!.path] : <String>[],
      };

      final response = await _dioClient.dio.post(
        '/publications',
        data: requestData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data['data'] ?? response.data;
      }

      throw Exception('Error al crear la publicación: ${response.statusCode}');
    } on DioException catch (e) {
      throw Exception('Error de red al crear publicación: ${e.error}');
    } catch (e) {
      throw Exception('Error inesperado al crear publicación: $e');
    }
  }
}
