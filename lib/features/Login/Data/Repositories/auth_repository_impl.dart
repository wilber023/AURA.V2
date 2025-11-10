// lib/features/Login/Data/Repositories/auth_repository_impl.dart

import 'package:aura_movil/features/Login/Data/DataSources/auth_local_datasource.dart';
import 'package:aura_movil/features/Login/Data/DataSources/auth_remote_datasource.dart';
import '../../../../Core/Network/dio_client.dart';

import '../../Domain/Entities/user_entity.dart';
import '../../Domain/Repositories/auth_repository.dart';
  
 

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final DioClient _dioClient;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  }) : _dioClient = DioClient();

  @override
  Future<UserEntity?> login({
    required String username,
    required String password,
  }) async {
    try {
      // Intenta autenticar con el servidor remoto
      final userModel = await remoteDataSource.login(username, password);
      
      // Actualizar tokens en DioClient si están disponibles
      if (userModel.accessToken != null) {
        _dioClient.updateTokens(
          userModel.accessToken,
          refreshToken: userModel.refreshToken,
        );
      }
      
      // Guarda el usuario y credenciales localmente
      await localDataSource.saveUser(userModel);
      await localDataSource.saveCredentials(username, password);
      
      return userModel.toEntity();
    } catch (e) {
      // Si falla la conexión, intenta validar localmente
      if (e.toString().contains('Network error')) {
        final isValid = await localDataSource.validateCredentials(
          username,
          password,
        );
        
        if (isValid) {
          final user = await localDataSource.getUser();
          if (user != null) {
            return user.toEntity();
          }
        }
      }
      
      // Si falla la autenticación, retorna null
      return null;
    }
  }

  @override
  Future<UserEntity?> register({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final userModel = await remoteDataSource.register(
        username,
        email,
        password,
      );
      
      // Actualizar tokens en DioClient si están disponibles
      if (userModel.accessToken != null) {
        _dioClient.updateTokens(
          userModel.accessToken,
          refreshToken: userModel.refreshToken,
        );
      }
      
      await localDataSource.saveUser(userModel);
      await localDataSource.saveCredentials(username, password);
      
      return userModel.toEntity();  
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> logout() async {
    // Limpiar tokens del DioClient
    _dioClient.clearTokens();
    
    // Limpiar datos locales
    await localDataSource.deleteUser();
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final user = await localDataSource.getUser();
    
    // Si tenemos un usuario guardado, restaurar tokens
    if (user != null && user.accessToken != null) {
      _dioClient.updateTokens(
        user.accessToken,
        refreshToken: user.refreshToken,
      );
    }
    
    return user?.toEntity();
  }

  @override
  Future<bool> recoverPassword({required String email}) async {
    try {
      await remoteDataSource.recoverPassword(email);
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    final user = await localDataSource.getUser();
    return user != null;
  }
}
