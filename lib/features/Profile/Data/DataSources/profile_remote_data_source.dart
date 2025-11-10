import 'package:dio/dio.dart';
import '../../../../Core/Network/dio_client.dart';
import '../Models/usuario_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UsuarioModel> crearPerfil(Map<String, dynamic> perfilData);
  Future<UsuarioModel> actualizarPerfil(String userId, Map<String, dynamic> perfilData);
  Future<void> agregarAmigo(String userId);
  Future<void> bloquearUsuario(String userId);
  Future<UsuarioModel?> obtenerPerfil(String userId);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final DioClient _dioClient;

  ProfileRemoteDataSourceImpl(this._dioClient);

  @override
  Future<UsuarioModel> crearPerfil(Map<String, dynamic> perfilData) async {
    try {
      final response = await _dioClient.dio.post('/profiles', data: perfilData);
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        final profileJson = response.data['data'] ?? response.data;
        return UsuarioModel.fromApiJson(profileJson);
      }
      
      throw Exception('Error al crear perfil: ${response.statusCode}');
    } on DioException catch (e) {
      throw Exception('Error de red al crear perfil: ${e.error}');
    } catch (e) {
      throw Exception('Error inesperado al crear perfil: $e');
    }
  }

  @override
  Future<UsuarioModel> actualizarPerfil(String userId, Map<String, dynamic> perfilData) async {
    try {
      final response = await _dioClient.dio.put('/profiles/$userId', data: perfilData);
      
      if (response.statusCode == 200) {
        final profileJson = response.data['data'] ?? response.data;
        return UsuarioModel.fromApiJson(profileJson);
      }
      
      throw Exception('Error al actualizar perfil: ${response.statusCode}');
    } on DioException catch (e) {
      throw Exception('Error de red al actualizar perfil: ${e.error}');
    } catch (e) {
      throw Exception('Error inesperado al actualizar perfil: $e');
    }
  }

  @override
  Future<void> agregarAmigo(String userId) async {
    try {
      final response = await _dioClient.dio.post('/profiles/$userId/friends');
      
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Error al agregar amigo: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Error de red al agregar amigo: ${e.error}');
    } catch (e) {
      throw Exception('Error inesperado al agregar amigo: $e');
    }
  }

  @override
  Future<void> bloquearUsuario(String userId) async {
    try {
      final response = await _dioClient.dio.post('/profiles/$userId/blocked-users');
      
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Error al bloquear usuario: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Error de red al bloquear usuario: ${e.error}');
    } catch (e) {
      throw Exception('Error inesperado al bloquear usuario: $e');
    }
  }

  @override
  Future<UsuarioModel?> obtenerPerfil(String userId) async {
    try {
      final response = await _dioClient.dio.get('/profiles/$userId');
      
      if (response.statusCode == 200) {
        final profileJson = response.data['data'] ?? response.data;
        return UsuarioModel.fromApiJson(profileJson);
      }
      
      return null;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return null;
      }
      throw Exception('Error de red al obtener perfil: ${e.error}');
    } catch (e) {
      throw Exception('Error inesperado al obtener perfil: $e');
    }
  }
}
