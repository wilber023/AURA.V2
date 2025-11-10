// lib/features/RecuperarPassword/Data/Repositories/recuperar_password_repository_impl.dart

import '../../Domain/Entities/recuperar_password_entity.dart';
import '../../Domain/Repositories/recuperar_password_repository.dart';
import '../DataSources/recuperar_password_datasource.dart';

class RecuperarPasswordRepositoryImpl implements RecuperarPasswordRepository {
  final RecuperarPasswordDataSource dataSource;

  RecuperarPasswordRepositoryImpl(this.dataSource);

  @override
  Future<RecuperarPasswordEntity> enviarEnlaceRecuperacion(String email) async {
    try {
      final result = await dataSource.enviarEnlaceRecuperacion(email);
      return result;
    } catch (e) {
      // Aquí podrías manejar excepciones específicas
      throw Exception('Error al enviar enlace de recuperación: $e');
    }
  }
}
