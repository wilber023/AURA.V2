import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'ubicacion_base_service.dart';
import 'ubicacion_models.dart';

/// Servicio especializado para la página de Comunidades
/// Maneja búsqueda de comunidades cercanas, grupos locales y conexiones geográficas
class UbicacionComunidadesService {
  // Singleton pattern
  static final UbicacionComunidadesService _instance = UbicacionComunidadesService._internal();
  factory UbicacionComunidadesService() => _instance;
  UbicacionComunidadesService._internal();

  final UbicacionBaseService _baseService = UbicacionBaseService();

  // URL base de la API - configurar según el backend
  static const String _apiBaseUrl = 'https://api.aura.com/v1'; // TODO: Configurar URL real
  
  // Headers para autenticación - se configurarán según el sistema de auth
  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer ${_getAuthToken()}', // TODO: Implementar token de auth
  };

  String _getAuthToken() {
    // TODO: Implementar obtención de token desde secure storage
    return '';
  }

  /// Obtiene comunidades cercanas con filtros opcionales
  Future<ResultadoBusqueda<UbicacionComunidad>> getComunidadesCercanas({
    String? categoria,
    double? maxDistanciaKm,
    bool soloPublicas = false,
    int? minMiembros,
    int? maxMiembros,
    List<String>? tags,
    int limite = 20,
  }) async {
    try {
      final ubicacionActual = _baseService.currentLocation;
      
      // Construir parámetros de consulta
      final queryParams = <String, String>{
        'limite': limite.toString(),
        if (categoria != null && categoria.toLowerCase() != 'todas') 
          'categoria': categoria,
        if (maxDistanciaKm != null) 
          'maxDistancia': maxDistanciaKm.toString(),
        if (soloPublicas) 
          'soloPublicas': 'true',
        if (minMiembros != null) 
          'minMiembros': minMiembros.toString(),
        if (maxMiembros != null) 
          'maxMiembros': maxMiembros.toString(),
        if (tags != null && tags.isNotEmpty) 
          'tags': tags.join(','),
      };
      
      // Agregar coordenadas si están disponibles
      if (ubicacionActual != null) {
        queryParams['lat'] = ubicacionActual.latitude.toString();
        queryParams['lon'] = ubicacionActual.longitude.toString();
      }

      final uri = Uri.parse('$_apiBaseUrl/comunidades/cercanas')
          .replace(queryParameters: queryParams);

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> comunidadesData = data['comunidades'] ?? [];
        
        final comunidades = comunidadesData
            .map((comunidadData) => UbicacionComunidad.fromMap(comunidadData))
            .toList();

        return ResultadoBusqueda<UbicacionComunidad>(
          elementos: comunidades,
          total: data['total'] ?? comunidades.length,
          hayMas: data['hayMas'] ?? false,
          mensaje: comunidades.isEmpty ? 'No se encontraron comunidades' : null,
        );
      } else {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }

    } catch (e) {
      debugPrint('Error obteniendo comunidades cercanas: $e');
      return const ResultadoBusqueda<UbicacionComunidad>(
        elementos: [],
        total: 0,
        mensaje: 'Error al cargar comunidades',
      );
    }
  }

  /// Obtiene una comunidad específica por ID
  Future<UbicacionComunidad?> getComunidadPorId(String id) async {
    try {
      final uri = Uri.parse('$_apiBaseUrl/comunidades/$id');
      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final comunidad = UbicacionComunidad.fromMap(data);

        // Calcular distancia si hay ubicación actual
        final ubicacionActual = _baseService.currentLocation;
        if (ubicacionActual != null) {
          comunidad.distanciaKm = _baseService.calculateDistance(
            ubicacionActual.latitude,
            ubicacionActual.longitude,
            comunidad.latitude,
            comunidad.longitude,
          );
        }

        return comunidad;
      } else if (response.statusCode == 404) {
        return null;
      } else {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      debugPrint('Error obteniendo comunidad por ID: $e');
      return null;
    }
  }

  /// Busca comunidades por nombre, descripción o tags
  Future<List<UbicacionComunidad>> buscarComunidades(String termino) async {
    if (termino.isEmpty) return [];

    try {
      final ubicacionActual = _baseService.currentLocation;
      
      final queryParams = <String, String>{
        'q': termino,
      };
      
      if (ubicacionActual != null) {
        queryParams['lat'] = ubicacionActual.latitude.toString();
        queryParams['lon'] = ubicacionActual.longitude.toString();
      }

      final uri = Uri.parse('$_apiBaseUrl/comunidades/buscar')
          .replace(queryParameters: queryParams);

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> comunidadesData = data['comunidades'] ?? [];
        
        return comunidadesData
            .map((comunidadData) => UbicacionComunidad.fromMap(comunidadData))
            .toList();
      } else {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      debugPrint('Error buscando comunidades: $e');
      return [];
    }
  }

  /// Obtiene comunidades populares (más miembros)
  Future<List<UbicacionComunidad>> getComunidadesPopulares({int limite = 5}) async {
    try {
      final ubicacionActual = _baseService.currentLocation;
      
      final queryParams = <String, String>{
        'limite': limite.toString(),
        'ordenPor': 'miembros',
      };
      
      if (ubicacionActual != null) {
        queryParams['lat'] = ubicacionActual.latitude.toString();
        queryParams['lon'] = ubicacionActual.longitude.toString();
      }

      final uri = Uri.parse('$_apiBaseUrl/comunidades/populares')
          .replace(queryParameters: queryParams);

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> comunidadesData = data['comunidades'] ?? [];
        
        return comunidadesData
            .map((comunidadData) => UbicacionComunidad.fromMap(comunidadData))
            .toList();
      } else {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      debugPrint('Error obteniendo comunidades populares: $e');
      return [];
    }
  }

  /// Obtiene comunidades recomendadas basadas en intereses del usuario
  Future<List<UbicacionComunidad>> getComunidadesRecomendadas({
    List<String>? interesesUsuario,
    int limite = 10,
  }) async {
    try {
      final ubicacionActual = _baseService.currentLocation;
      
      final queryParams = <String, String>{
        'limite': limite.toString(),
        if (interesesUsuario != null && interesesUsuario.isNotEmpty)
          'intereses': interesesUsuario.join(','),
      };
      
      if (ubicacionActual != null) {
        queryParams['lat'] = ubicacionActual.latitude.toString();
        queryParams['lon'] = ubicacionActual.longitude.toString();
      }

      final uri = Uri.parse('$_apiBaseUrl/comunidades/recomendadas')
          .replace(queryParameters: queryParams);

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> comunidadesData = data['comunidades'] ?? [];
        
        return comunidadesData
            .map((comunidadData) => UbicacionComunidad.fromMap(comunidadData))
            .toList();
      } else {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      debugPrint('Error obteniendo comunidades recomendadas: $e');
      return [];
    }
  }

  /// Obtiene estadísticas de comunidades por categoría
  Future<Map<String, int>> getEstadisticasPorCategoria() async {
    try {
      final uri = Uri.parse('$_apiBaseUrl/comunidades/estadisticas/categorias');
      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Map<String, int>.from(data['estadisticas'] ?? {});
      } else {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      debugPrint('Error obteniendo estadísticas por categoría: $e');
      return {};
    }
  }

  /// Obtiene todas las categorías disponibles
  Future<List<String>> getCategorias() async {
    try {
      final uri = Uri.parse('$_apiBaseUrl/comunidades/categorias');
      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> categoriasData = data['categorias'] ?? [];
        
        final categorias = categoriasData.map((cat) => cat.toString()).toList();
        categorias.sort();
        return ['Todas', ...categorias];
      } else {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      debugPrint('Error obteniendo categorías: $e');
      return ['Todas'];
    }
  }

  /// Obtiene todos los tags únicos
  Future<List<String>> getTags() async {
    try {
      final uri = Uri.parse('$_apiBaseUrl/comunidades/tags');
      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> tagsData = data['tags'] ?? [];
        
        final tags = tagsData.map((tag) => tag.toString()).toList();
        tags.sort();
        return tags;
      } else {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      debugPrint('Error obteniendo tags: $e');
      return [];
    }
  }

  /// Verifica si el usuario puede unirse a una comunidad
  bool puedeUnirse(UbicacionComunidad comunidad) {
    // Verificar si es pública
    if (!comunidad.esPublica) return false;

    // Aquí se podrían agregar más validaciones como:
    // - Verificar si ya es miembro
    // - Validar restricciones geográficas
    // - Verificar requisitos específicos

    return true;
  }

  /// Obtiene la distancia formateada a una comunidad
  String getDistanciaTexto(UbicacionComunidad comunidad) {
    if (comunidad.distanciaKm == null) {
      final ubicacionActual = _baseService.currentLocation;
      if (ubicacionActual != null) {
        final distancia = _baseService.calculateDistance(
          ubicacionActual.latitude,
          ubicacionActual.longitude,
          comunidad.latitude,
          comunidad.longitude,
        );
        return _formatearDistancia(distancia);
      }
      return 'Distancia no disponible';
    }
    return _formatearDistancia(comunidad.distanciaKm!);
  }

  // === MÉTODOS PRIVADOS ===

  String _formatearDistancia(double distanciaKm) {
    if (distanciaKm < 1) {
      return '${(distanciaKm * 1000).round()} m';
    } else if (distanciaKm < 10) {
      return '${distanciaKm.toStringAsFixed(1)} km';
    } else {
      return '${distanciaKm.round()} km';
    }
  }
}
