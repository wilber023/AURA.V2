// lib/Core/Interceptor/interceptor_token.dart

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter/foundation.dart';

class TokenInterceptor extends Interceptor {
  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  
  String? _accessToken;
  String? _refreshToken;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  
  // Lock para evitar múltiples refreshes simultáneos
  bool _isRefreshing = false;

  TokenInterceptor() {
    _initTokens();
  }

  /// Inicializar tokens desde el almacenamiento seguro
  void _initTokens() async {
    try {
      _accessToken = await _storage.read(key: tokenKey);
      _refreshToken = await _storage.read(key: refreshTokenKey);
      
      if (kDebugMode && _accessToken != null) {
        print('🔑 Token cargado desde almacenamiento seguro');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error cargando tokens: $e');
      }
    }
  }

  /// Actualizar tokens y guardarlos
  void updateTokens(String? accessToken, {String? refreshToken}) async {
    _accessToken = accessToken;
    
    if (refreshToken != null) {
      _refreshToken = refreshToken;
    }

    try {
      if (accessToken != null) {
        await _storage.write(key: tokenKey, value: accessToken);
        if (kDebugMode) {
          print('🔑 Token de acceso actualizado');
        }
      } else {
        await _storage.delete(key: tokenKey);
        if (kDebugMode) {
          print('🗑️ Token de acceso eliminado');
        }
      }

      if (refreshToken != null) {
        await _storage.write(key: refreshTokenKey, value: refreshToken);
        if (kDebugMode) {
          print('🔄 Refresh token actualizado');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error guardando tokens: $e');
      }
    }
  }

  /// Limpiar todos los tokens
  void clearTokens() async {
    _accessToken = null;
    _refreshToken = null;
    
    try {
      await _storage.delete(key: tokenKey);
      await _storage.delete(key: refreshTokenKey);
      
      if (kDebugMode) {
        print('🗑️ Tokens eliminados');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error eliminando tokens: $e');
      }
    }
  }

  /// Obtener token actual (puede ser null)
  String? get currentToken => _accessToken;
  
  /// Verificar si hay un token válido
  bool get hasToken => _accessToken != null && _accessToken!.isNotEmpty;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // Cargar token si no está en memoria
    if (_accessToken == null) {
      _accessToken = await _storage.read(key: tokenKey);
    }

    // Agregar token a peticiones que lo requieran
    if (_shouldAddToken(options) && _accessToken != null) {
      options.headers['Authorization'] = 'Bearer $_accessToken';
      
      if (kDebugMode) {
        print('🔑 Token agregado a la petición: ${options.method} ${options.path}');
      }
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final response = err.response;
    final requestOptions = err.requestOptions;

    // Manejar error 401 (Unauthorized)
    if (response?.statusCode == 401 && _shouldAttemptRefresh(requestOptions)) {
      try {
        // Intentar refrescar el token
        final newToken = await _refreshAccessToken();
        
        if (newToken != null) {
          // Actualizar el token en la petición original
          requestOptions.headers['Authorization'] = 'Bearer $newToken';
          
          // Reintentar la petición original
          final dio = Dio();
          final retryResponse = await dio.fetch(requestOptions);
          
          handler.resolve(retryResponse);
          return;
        }
      } catch (e) {
        if (kDebugMode) {
          print('❌ Error refrescando token: $e');
        }
        
        // Si falla el refresh, limpiar tokens y proceder con el error
        clearTokens();
      }
    }

    handler.next(err);
  }

  /// Determinar si se debe agregar token a la petición
  bool _shouldAddToken(RequestOptions options) {
    // No agregar token a endpoints de autenticación
    final authPaths = ['/auth/login', '/auth/register', '/auth/refresh'];
    final currentPath = options.path.toLowerCase();
    
    return !authPaths.any((path) => currentPath.contains(path));
  }

  /// Determinar si se debe intentar refrescar el token
  bool _shouldAttemptRefresh(RequestOptions options) {
    // No intentar refresh en endpoints de auth (evitar loops infinitos)
    final authPaths = ['/auth/login', '/auth/register', '/auth/refresh'];
    final currentPath = options.path.toLowerCase();
    
    return _refreshToken != null && 
           !authPaths.any((path) => currentPath.contains(path)) &&
           !_isRefreshing;
  }

  /// Refrescar el token de acceso
  Future<String?> _refreshAccessToken() async {
    if (_refreshToken == null || _isRefreshing) {
      return null;
    }

    _isRefreshing = true;
    
    try {
      if (kDebugMode) {
        print('🔄 Refrescando token de acceso...');
      }

      final dio = Dio();
      final response = await dio.post(
        '${dio.options.baseUrl}/auth/refresh',
        data: {'refresh_token': _refreshToken},
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final newAccessToken = data['access_token'] as String?;
        final newRefreshToken = data['refresh_token'] as String?;

        if (newAccessToken != null) {
          updateTokens(newAccessToken, refreshToken: newRefreshToken);
          
          if (kDebugMode) {
            print('✅ Token refrescado exitosamente');
          }
          
          return newAccessToken;
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error en refresh de token: $e');
      }
      
      // Si falla el refresh, limpiar tokens
      clearTokens();
    } finally {
      _isRefreshing = false;
    }

    return null;
  }

  /// Método para obtener información del token (opcional)
  Map<String, dynamic>? getTokenInfo() {
    if (_accessToken == null) return null;
    
    try {
      // Decodificar JWT básico (solo para info, no para validación)
      final parts = _accessToken!.split('.');
      if (parts.length != 3) return null;
      
      // Decodificar payload (segunda parte)
      String payload = parts[1];
      
      // Agregar padding si es necesario
      while (payload.length % 4 != 0) {
        payload += '=';
      }
      
      // Aquí podrías decodificar el JWT si necesitas más información
      
      return {
        'hasToken': true,
        'tokenLength': _accessToken!.length,
        'hasRefresh': _refreshToken != null,
      };
    } catch (e) {
      return {'hasToken': true, 'error': 'Invalid token format'};
    }
  }
}

