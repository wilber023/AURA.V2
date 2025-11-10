import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Agregar timestamp para cálculo de duración
    options.extra['start_time'] = DateTime.now().millisecondsSinceEpoch;
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final DioException customError;

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        customError = DioException(
          requestOptions: err.requestOptions,
          error: 'Tiempo de conexión agotado. Verifica tu conexión a internet.',
          type: err.type,
        );
        break;

      case DioExceptionType.badResponse:
        customError = _handleBadResponse(err);
        break;

      case DioExceptionType.connectionError:
        customError = DioException(
          requestOptions: err.requestOptions,
          error: 'Error de conexión. Verifica tu conexión a internet.',
          type: err.type,
        );
        break;

      case DioExceptionType.cancel:
        customError = DioException(
          requestOptions: err.requestOptions,
          error: 'Petición cancelada.',
          type: err.type,
        );
        break;

      default:
        customError = DioException(
          requestOptions: err.requestOptions,
          error: 'Error inesperado: ${err.message}',
          type: err.type,
        );
        break;
    }

    // Implementar reintentos automáticos para errores de red
    if (_shouldRetry(err) && _getRetryCount(err.requestOptions) < 3) {
      _incrementRetryCount(err.requestOptions);
      
      if (kDebugMode) {
        print('🔄 Reintentando petición (${_getRetryCount(err.requestOptions)}/3)');
      }
      
      // Reintento con delay exponencial
      Future.delayed(
        Duration(seconds: _getRetryCount(err.requestOptions) * 2),
        () async {
          try {
            final response = await _retry(err.requestOptions);
            handler.resolve(response);
          } catch (e) {
            handler.next(err);
          }
        },
      );
      return;
    }

    handler.next(customError);
  }

  DioException _handleBadResponse(DioException err) {
    final response = err.response;
    if (response == null) {
      return DioException(
        requestOptions: err.requestOptions,
        error: 'Respuesta vacía del servidor.',
        type: err.type,
      );
    }

    final statusCode = response.statusCode;
    String errorMessage;

    switch (statusCode) {
      case 400:
        errorMessage = _extractErrorMessage(response.data) ?? 'Petición inválida.';
        break;
      case 401:
        errorMessage = 'No autorizado. Tu sesión ha expirado.';
        break;
      case 403:
        errorMessage = 'Acceso denegado. No tienes permisos para realizar esta acción.';
        break;
      case 404:
        errorMessage = 'Recurso no encontrado.';
        break;
      case 429:
        errorMessage = 'Demasiadas peticiones. Inténtalo más tarde.';
        break;
      case 500:
        errorMessage = 'Error interno del servidor. Inténtalo más tarde.';
        break;
      case 502:
        errorMessage = 'El servidor no está disponible. Inténtalo más tarde.';
        break;
      case 503:
        errorMessage = 'Servicio no disponible. Inténtalo más tarde.';
        break;
      default:
        errorMessage = _extractErrorMessage(response.data) ?? 
            'Error del servidor (${statusCode}).';
        break;
    }

    return DioException(
      requestOptions: err.requestOptions,
      response: response,
      error: errorMessage,
      type: err.type,
    );
  }

  String? _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['message'] ?? data['error'] ?? data['msg'];
    }
    return null;
  }

  bool _shouldRetry(DioException err) {
    return err.type == DioExceptionType.connectionTimeout ||
           err.type == DioExceptionType.sendTimeout ||
           err.type == DioExceptionType.receiveTimeout ||
           err.type == DioExceptionType.connectionError ||
           (err.response?.statusCode != null && 
            [502, 503, 504].contains(err.response!.statusCode));
  }

  int _getRetryCount(RequestOptions options) {
    return options.extra['retry_count'] ?? 0;
  }

  void _incrementRetryCount(RequestOptions options) {
    options.extra['retry_count'] = _getRetryCount(options) + 1;
  }

  Future<Response<dynamic>> _retry(RequestOptions requestOptions) {
    final dio = Dio();
    return dio.fetch(requestOptions);
  }
}
