import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthInterceptor extends Interceptor {
  String? _token;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  AuthInterceptor() {
    _initToken();
  }

  void _initToken() async {
    _token = await _storage.read(key: 'auth_token');
  }

  void updateToken(String? token) {
    _token = token;
    if (token != null) {
      _storage.write(key: 'auth_token', value: token);
    } else {
      _storage.delete(key: 'auth_token');
    }
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // Si no tenemos token en memoria, intentar cargar desde storage
    if (_token == null) {
      _token = await _storage.read(key: 'auth_token');
    }

    // Agregar token si está disponible
    if (_token != null) {
      options.headers['Authorization'] = 'Bearer $_token';
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Si el error es 401 (Unauthorized), limpiar el token
    if (err.response?.statusCode == 401) {
      _token = null;
      await _storage.delete(key: 'auth_token');
    }
    
    handler.next(err);
  }
}
