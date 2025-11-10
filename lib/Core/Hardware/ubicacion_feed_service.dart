import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'ubicacion_base_service.dart';
import 'ubicacion_models.dart';

/// Servicio especializado para la página de Feed
/// Maneja formateo de ubicaciones para posts, direcciones legibles y geolocalización de contenido
class UbicacionFeedService {
  // Singleton pattern
  static final UbicacionFeedService _instance = UbicacionFeedService._internal();
  factory UbicacionFeedService() => _instance;
  UbicacionFeedService._internal();

  final UbicacionBaseService _baseService = UbicacionBaseService();

  // API endpoints
  static const String _baseUrl = 'https://api.aura.com/v1';

  // Cache de direcciones para evitar llamadas repetidas
  final Map<String, String> _direccionesCache = {};

  /// Obtiene la ubicación actual formateada para mostrar en posts
  Future<UbicacionPost?> obtenerUbicacionParaPost({
    bool mostrarUbicacionCompleta = false,
  }) async {
    try {
      final ubicacionActual = await _baseService.getCurrentLocation();
      if (ubicacionActual == null) return null;

      final direccion = await _obtenerDireccionFormateada(
        ubicacionActual.latitude,
        ubicacionActual.longitude,
        mostrarUbicacionCompleta,
      );

      return UbicacionPost(
        latitude: ubicacionActual.latitude,
        longitude: ubicacionActual.longitude,
        direccionCompleta: direccion,
        ciudad: _extraerCiudad(direccion),
        estado: _extraerEstado(direccion),
        pais: 'México',
        mostrarUbicacion: true,
      );
    } catch (e) {
      debugPrint('Error obteniendo ubicación para post: $e');
      return _obtenerUbicacionPorDefecto();
    }
  }

  /// Convierte coordenadas a texto legible para mostrar en posts
  Future<String> formatearUbicacionParaPost(double lat, double lon, {
    bool versionCorta = true,
  }) async {
    try {
      final cacheKey = '${lat.toStringAsFixed(4)},${lon.toStringAsFixed(4)}';
      
      // Verificar cache
      if (_direccionesCache.containsKey(cacheKey)) {
        final direccionCacheada = _direccionesCache[cacheKey]!;
        return versionCorta ? _acortarDireccion(direccionCacheada) : direccionCacheada;
      }

      // Obtener dirección via API de geocodificación
      final response = await http.get(
        Uri.parse('$_baseUrl/geocoding/reverse').replace(queryParameters: {
          'lat': lat.toString(),
          'lng': lon.toString(),
        }),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${await _getAuthToken()}',
        },
      );

      String direccion;
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        direccion = data['formatted_address'] ?? 'Tuxtla Gutiérrez, Chiapas';
      } else {
        direccion = 'Tuxtla Gutiérrez, Chiapas';
      }
      
      // Guardar en cache
      _direccionesCache[cacheKey] = direccion;

      return versionCorta ? _acortarDireccion(direccion) : direccion;
    } catch (e) {
      debugPrint('Error formateando ubicación: $e');
      return 'Tuxtla Gutiérrez, Chiapas';
    }
  }

  /// Genera ubicaciones sugeridas para posts basadas en lugares populares
  Future<List<UbicacionPost>> obtenerUbicacionesSugeridas() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/lugares/populares'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${await _getAuthToken()}',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> lugaresJson = data['lugares'] ?? [];
        
        return lugaresJson.map((json) => UbicacionPost.fromMap(json)).toList();
      } else {
        // Fallback a ubicaciones por defecto
        return _obtenerUbicacionesPorDefecto();
      }
    } catch (e) {
      debugPrint('Error obteniendo ubicaciones sugeridas: $e');
      return _obtenerUbicacionesPorDefecto();
    }
  }

  /// Busca ubicaciones por nombre para posts
  Future<List<UbicacionPost>> buscarUbicaciones(String query) async {
    try {
      if (query.isEmpty) return [];

      final response = await http.get(
        Uri.parse('$_baseUrl/lugares/buscar').replace(queryParameters: {
          'q': query,
        }),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${await _getAuthToken()}',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> lugaresJson = data['lugares'] ?? [];
        
        return lugaresJson.map((json) => UbicacionPost.fromMap(json)).toList();
      } else {
        return [];
      }
    } catch (e) {
      debugPrint('Error buscando ubicaciones: $e');
      return [];
    }
  }

  /// Obtiene posts cercanos a una ubicación específica desde la API
  Future<List<Map<String, dynamic>>> obtenerPostsCercanos({
    required double lat,
    required double lon,
    double radioKm = 10.0,
    int limite = 20,
  }) async {
    try {
      final queryParams = {
        'lat': lat.toString(),
        'lng': lon.toString(),
        'radio': radioKm.toString(),
        'limite': limite.toString(),
      };

      final uri = Uri.parse('$_baseUrl/posts/cercanos').replace(
        queryParameters: queryParams,
      );

      final response = await http.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${await _getAuthToken()}',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> postsJson = data['posts'] ?? [];
        
        // Calcular distancias para cada post
        final postsConDistancia = <Map<String, dynamic>>[];
        
        for (final post in postsJson) {
          final postData = Map<String, dynamic>.from(post);
          
          if (postData['ubicacion'] != null) {
            final ubicacionPost = postData['ubicacion'];
            final postLat = ubicacionPost['latitude']?.toDouble();
            final postLon = ubicacionPost['longitude']?.toDouble();
            
            if (postLat != null && postLon != null) {
              final distancia = _baseService.calculateDistance(lat, lon, postLat, postLon);
              postData['distancia'] = distancia;
              postData['ubicacion_texto'] = await formatearUbicacionParaPost(postLat, postLon);
            }
          }
          
          postsConDistancia.add(postData);
        }
        
        // Ordenar por distancia
        postsConDistancia.sort((a, b) => 
          (a['distancia'] ?? double.infinity).compareTo(b['distancia'] ?? double.infinity)
        );
        
        return postsConDistancia;
      } else {
        throw Exception('Error al obtener posts: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error en obtenerPostsCercanos: $e');
      return [];
    }
  }

  /// Calcula la distancia entre la ubicación actual y una ubicación de post
  Future<String> obtenerDistanciaAPost(UbicacionPost ubicacionPost) async {
    if (ubicacionPost.latitude == null || ubicacionPost.longitude == null) {
      return '';
    }

    final ubicacionActual = _baseService.currentLocation;
    if (ubicacionActual == null) return '';

    final distancia = _baseService.calculateDistance(
      ubicacionActual.latitude,
      ubicacionActual.longitude,
      ubicacionPost.latitude!,
      ubicacionPost.longitude!,
    );

    if (distancia < 1) {
      return 'A ${(distancia * 1000).round()} m';
    } else {
      return 'A ${distancia.toStringAsFixed(1)} km';
    }
  }

  /// Valida si una ubicación está dentro del área de servicio
  bool validarUbicacionEnAreaServicio(double lat, double lon) {
    // Validar que esté dentro de Chiapas (coordenadas aproximadas)
    const double chiapasLatMin = 14.5;
    const double chiapasLatMax = 17.9;
    const double chiapasLonMin = -94.3;
    const double chiapasLonMax = -90.2;

    return lat >= chiapasLatMin && 
           lat <= chiapasLatMax && 
           lon >= chiapasLonMin && 
           lon <= chiapasLonMax;
  }

  // Métodos privados de utilidad

  Future<String> _obtenerDireccionFormateada(
    double lat, 
    double lon, 
    bool completa,
  ) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/geocoding/reverse').replace(queryParameters: {
          'lat': lat.toString(),
          'lng': lon.toString(),
          'formato': completa ? 'completo' : 'corto',
        }),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${await _getAuthToken()}',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['formatted_address'] ?? 'Tuxtla Gutiérrez, Chiapas';
      } else {
        return 'Tuxtla Gutiérrez, Chiapas';
      }
    } catch (e) {
      debugPrint('Error obteniendo dirección formateada: $e');
      return 'Tuxtla Gutiérrez, Chiapas';
    }
  }

  String _acortarDireccion(String direccion) {
    // Acortar dirección para mostrar solo lo más relevante
    final partes = direccion.split(',');
    if (partes.length >= 2) {
      return '${partes[0].trim()}, ${partes[1].trim()}';
    }
    return direccion;
  }

  String _extraerCiudad(String direccion) {
    final partes = direccion.split(',');
    if (partes.length >= 2) {
      return partes[1].trim();
    }
    return 'Tuxtla Gutiérrez';
  }

  String _extraerEstado(String direccion) {
    final partes = direccion.split(',');
    if (partes.length >= 3) {
      return partes[2].trim();
    }
    return 'Chiapas';
  }

  UbicacionPost _obtenerUbicacionPorDefecto() {
    return UbicacionPost(
      latitude: 16.7516,
      longitude: -93.1161,
      ciudad: 'Tuxtla Gutiérrez',
      estado: 'Chiapas',
      pais: 'México',
      direccionCompleta: 'Centro, Tuxtla Gutiérrez, Chiapas',
      mostrarUbicacion: true,
    );
  }

  List<UbicacionPost> _obtenerUbicacionesPorDefecto() {
    return [
      UbicacionPost(
        latitude: 16.7516,
        longitude: -93.1161,
        ciudad: 'Tuxtla Gutiérrez',
        estado: 'Chiapas',
        pais: 'México',
        direccionCompleta: 'Centro, Tuxtla Gutiérrez, Chiapas',
        mostrarUbicacion: true,
      ),
      UbicacionPost(
        latitude: 16.7640,
        longitude: -93.0960,
        ciudad: 'Tuxtla Gutiérrez',
        estado: 'Chiapas',
        pais: 'México',
        direccionCompleta: 'Zona Dorada, Tuxtla Gutiérrez, Chiapas',
        mostrarUbicacion: true,
      ),
      UbicacionPost(
        latitude: 16.7380,
        longitude: -93.1280,
        ciudad: 'Tuxtla Gutiérrez',
        estado: 'Chiapas',
        pais: 'México',
        direccionCompleta: 'Parque de la Marimba, Tuxtla Gutiérrez, Chiapas',
        mostrarUbicacion: true,
      ),
    ];
  }

  Future<String> _getAuthToken() async {
    // TODO: Implementar obtención del token de autenticación real
    return 'token_placeholder';
  }
}
