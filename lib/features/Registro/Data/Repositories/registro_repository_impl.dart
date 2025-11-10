// lib/features/Registro/Data/Repositories/registro_repository_impl.dart

import 'package:aura_movil/features/Registro/Data/DataSources/registro_local_datasource.dart';
import 'package:aura_movil/features/Registro/Data/DataSources/registro_remote_datasource.dart';
 
import '../../Domain/Entities/interes_entity.dart';
import '../../Domain/Repositories/registro_repository.dart';
import '../Models/registro_model.dart';

class RegistroRepositoryImpl implements RegistroRepository {
  final RegistroRemoteDataSource remoteDataSource;
  final RegistroLocalDataSource localDataSource;

  RegistroRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<bool> registrarUsuario({
    required String username,
    required String password,
    required String email,
  }) async {
    try {
      final registroModel = RegistroModel(
        username: username,
        password: password,
        email: email,
      );

      // Intenta registrar en el servidor remoto
      final exito = await remoteDataSource.registrarUsuario(registroModel);

      if (exito) {
        // Guarda localmente si tiene éxito
        await localDataSource.guardarRegistro(registroModel);
        return true;
      }

      return false;
    } catch (e) {
      // Si falla la conexión, guarda localmente
      if (e.toString().contains('Network error')) {
        final registroModel = RegistroModel(
          username: username,
          password: password,
          email: email,
        );
        await localDataSource.guardarRegistro(registroModel);
        return true;
      }
      return false;
    }
  }

  @override
  Future<bool> completarRegistro({
    required String username,
    required List<String> intereses,
  }) async {
    try {
      // Intenta completar en el servidor
      final exito = await remoteDataSource.completarRegistro(username, intereses);

      if (exito) {
        // Actualiza localmente
        await localDataSource.actualizarIntereses(username, intereses);
        return true;
      }

      return false;
    } catch (e) {
      // Si falla la conexión, actualiza solo localmente
      if (e.toString().contains('Network error')) {
        await localDataSource.actualizarIntereses(username, intereses);
        return true;
      }
      return false;
    }
  }

  @override
  Future<List<InteresEntity>> obtenerInteresesDisponibles() async {
    try {
      // Intenta obtener del servidor
      final intereses = await remoteDataSource.obtenerIntereses();
      return intereses.map((model) => model.toEntity()).toList();
    } catch (e) {
      // Si falla, usa los locales
      final intereses = await localDataSource.obtenerInteresesLocales();
      return intereses.map((model) => model.toEntity()).toList();
    }
  }

  @override
  Future<bool> validarUsername(String username) async {
    try {
      return await remoteDataSource.verificarUsernameDisponible(username);
    } catch (e) {
      // Si no hay conexión, verifica localmente
      final registro = await localDataSource.obtenerRegistro(username);
      return registro == null;
    }
  }

  @override
  Future<bool> validarEmail(String email) async {
    try {
      return await remoteDataSource.verificarEmailDisponible(email);
    } catch (e) {
      // Si no hay conexión, asume que está disponible
      return true;
    }
  }
}
