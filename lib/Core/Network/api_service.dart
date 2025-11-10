// lib/Core/Network/api_service.dart

import 'package:flutter/foundation.dart';
import 'dio_client.dart';
import 'api_constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  late final DioClient _dioClient;
  String _currentEnvironment = 'dev';

  factory ApiService() {
    return _instance;
  }

  ApiService._internal() {
    _dioClient = DioClient();
  }

  DioClient get client => _dioClient;

  /// Configurar el entorno de la API
  void setEnvironment(String environment) {
    _currentEnvironment = environment;
    String baseUrl;
    
    switch (environment.toLowerCase()) {
      case 'prod':
      case 'production':
        baseUrl = ApiConstants.prodBaseUrl;
        break;
      case 'staging':
        baseUrl = ApiConstants.stagingBaseUrl;
        break;
      case 'dev':
      case 'development':
      default:
        baseUrl = ApiConstants.devBaseUrl;
        break;
    }
    
    _dioClient.updateBaseUrl(baseUrl);
    
    if (kDebugMode) {
      print('🌐 API Environment set to: $environment');
      print('📍 Base URL: $baseUrl');
    }
  }

  /// Obtener el entorno actual
  String get currentEnvironment => _currentEnvironment;

  /// Verificar si hay conexión a la API
  Future<bool> checkConnection() async {
    try {
      final response = await _dioClient.dio.get('/health');
      return response.statusCode == 200;
    } catch (e) {
      if (kDebugMode) {
        print('❌ API Health check failed: $e');
      }
      return false;
    }
  }

  /// Obtener información del token actual
  Map<String, dynamic>? get tokenInfo => _dioClient.tokenInfo;

  /// Verificar si hay un token válido
  bool get hasValidToken => _dioClient.hasToken;

  /// Configurar tokens
  void setTokens(String? accessToken, {String? refreshToken}) {
    _dioClient.updateTokens(accessToken, refreshToken: refreshToken);
  }

  /// Limpiar tokens
  void clearTokens() {
    _dioClient.clearTokens();
  }

  /// Obtener el estado de la autenticación
  Map<String, dynamic> getAuthStatus() {
    return {
      'hasToken': _dioClient.hasToken,
      'currentToken': _dioClient.currentToken != null ? '***' : null,
      'tokenInfo': _dioClient.tokenInfo,
      'environment': _currentEnvironment,
      'baseUrl': _dioClient.dio.options.baseUrl,
    };
  }

  void dispose() {
    _dioClient.dispose();
  }
}
