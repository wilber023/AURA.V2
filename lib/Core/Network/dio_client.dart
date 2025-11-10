import 'package:dio/dio.dart';
import '../Interceptor/interceptor_token.dart';
import '../Interceptor/error_interceptor.dart';
import '../Interceptor/logging_interceptor.dart';
import 'api_constants.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();
  late final Dio _dio;
  late final TokenInterceptor _tokenInterceptor;

  factory DioClient() {
    return _instance;
  }

  DioClient._internal() {
    _dio = Dio();
    _tokenInterceptor = TokenInterceptor();
    _initializeInterceptors();
    _configureOptions();
  }

  Dio get dio => _dio;

  void _configureOptions() {
    _dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl, // Usar URL de API constants
      connectTimeout: ApiConstants.connectTimeout,
      receiveTimeout: ApiConstants.receiveTimeout,
      sendTimeout: ApiConstants.sendTimeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'X-API-Version': '1.0',
      },
    );
  }

  void _initializeInterceptors() {
    _dio.interceptors.addAll([
      LoggingInterceptor(),
      _tokenInterceptor, // Usar el nuevo TokenInterceptor
      ErrorInterceptor(),
    ]);
  }

  // Método para configurar o actualizar tokens
  void updateTokens(String? accessToken, {String? refreshToken}) {
    _tokenInterceptor.updateTokens(accessToken, refreshToken: refreshToken);
  }

  // Método para limpiar todos los tokens
  void clearTokens() {
    _tokenInterceptor.clearTokens();
  }

  // Método para obtener el token actual
  String? get currentToken => _tokenInterceptor.currentToken;

  // Método para verificar si hay token
  bool get hasToken => _tokenInterceptor.hasToken;

  // Método para obtener información del token
  Map<String, dynamic>? get tokenInfo => _tokenInterceptor.getTokenInfo();

  // Método para cambiar la URL base (útil para testing/staging)
  void updateBaseUrl(String newBaseUrl) {
    _dio.options.baseUrl = newBaseUrl;
  }

  void dispose() {
    _dio.close();
  }
}
