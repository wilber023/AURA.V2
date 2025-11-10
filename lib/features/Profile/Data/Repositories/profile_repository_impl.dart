import '../../Domain/Entities/usuario.dart';
import '../../Domain/Repositories/profile_repository.dart';
import '../DataSources/profile_local_datasource.dart';
import '../DataSources/profile_remote_data_source.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileLocalDatasource localDatasource;
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({
    required this.localDatasource,
    required this.remoteDataSource,
  });

  @override
  Future<Usuario?> getUsuario() async {
    try {
      // Intentar obtener del DataSource local primero
      final userData = await localDatasource.obtenerUsuario();
      return userData; // UsuarioModel extiende Usuario, se puede retornar directamente
    } catch (e) {
      // Si falla, podríamos implementar lógica adicional aquí
      // Por ahora, devolvemos null
      return null;
    }
  }

  Future<Usuario> crearPerfil(Map<String, dynamic> perfilData) async {
    try {
      final usuarioCreado = await remoteDataSource.crearPerfil(perfilData);
      return usuarioCreado;
    } catch (e) {
      throw Exception('Error al crear perfil: $e');
    }
  }

  Future<Usuario> actualizarPerfil(String userId, Map<String, dynamic> perfilData) async {
    try {
      final usuarioActualizado = await remoteDataSource.actualizarPerfil(userId, perfilData);
      return usuarioActualizado;
    } catch (e) {
      throw Exception('Error al actualizar perfil: $e');
    }
  }

  Future<void> agregarAmigo(String userId) async {
    try {
      await remoteDataSource.agregarAmigo(userId);
    } catch (e) {
      throw Exception('Error al agregar amigo: $e');
    }
  }

  Future<void> bloquearUsuario(String userId) async {
    try {
      await remoteDataSource.bloquearUsuario(userId);
    } catch (e) {
      throw Exception('Error al bloquear usuario: $e');
    }
  }
}
