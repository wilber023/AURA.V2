import 'dart:convert';
import 'package:http/http.dart' as http;
import 'ubicacion_base_service.dart';
import 'ubicacion_models.dart';

class UbicacionActividadesService {
  static final UbicacionActividadesService _instance = UbicacionActividadesService._internal();
  factory UbicacionActividadesService() => _instance;
  UbicacionActividadesService._internal();

  final UbicacionBaseService _baseService = UbicacionBaseService();

  // API endpoints para actividades
  static const String _baseUrl = 'https://api.aura.com/v1';
  static const String _actividadesEndpoint = '/actividades';
  static const String _categoriasEndpoint = '/categorias';
  static const String _filtrosEndpoint = '/filtros';

  /// Obtiene actividades cercanas basado en la ubicación actual
  Future<List<UbicacionActividad>> obtenerActividadesCercanas({
    required double radioKm,
    String? categoria,
    DateTime? fechaInicio,
    DateTime? fechaFin,
  }) async {
    try {
      final ubicacionActual = await _baseService.getCurrentLocation();
      if (ubicacionActual == null) {
        throw Exception('No se pudo obtener la ubicación actual');
      }

      final queryParams = {
        'lat': ubicacionActual.latitude.toString(),
        'lng': ubicacionActual.longitude.toString(),
        'radio': radioKm.toString(),
        if (categoria != null) 'categoria': categoria,
        if (fechaInicio != null) 'fecha_inicio': fechaInicio.toIso8601String(),
        if (fechaFin != null) 'fecha_fin': fechaFin.toIso8601String(),
      };

      final uri = Uri.parse('$_baseUrl$_actividadesEndpoint').replace(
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
        final List<dynamic> actividadesJson = data['actividades'] ?? [];
        
        return actividadesJson.map((json) => UbicacionActividad.fromMap(json)).toList();
      } else {
        throw Exception('Error al obtener actividades: ${response.statusCode}');
      }
    } catch (e) {
      print('Error en obtenerActividadesCercanas: $e');
      return [];
    }
  }

  /// Obtiene todas las categorías disponibles de actividades
  Future<List<String>> obtenerCategorias() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl$_categoriasEndpoint'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${await _getAuthToken()}',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> categoriasJson = data['categorias'] ?? [];
        return categoriasJson.map((cat) => cat.toString()).toList();
      } else {
        throw Exception('Error al obtener categorías: ${response.statusCode}');
      }
    } catch (e) {
      print('Error en obtenerCategorias: $e');
      return ['Deporte', 'Arte', 'Educación', 'Salud', 'Tecnología', 'Música'];
    }
  }

  /// Filtra actividades por múltiples criterios
  Future<List<UbicacionActividad>> filtrarActividades({
    String? categoria,
    double? distanciaMaxima,
    DateTime? fechaInicio,
    DateTime? fechaFin,
    bool? disponible,
    String? organizacion,
  }) async {
    try {
      final ubicacionActual = await _baseService.getCurrentLocation();
      if (ubicacionActual == null) {
        throw Exception('No se pudo obtener la ubicación actual');
      }

      final queryParams = <String, String>{
        'lat': ubicacionActual.latitude.toString(),
        'lng': ubicacionActual.longitude.toString(),
      };

      if (categoria != null) queryParams['categoria'] = categoria;
      if (distanciaMaxima != null) queryParams['distancia_maxima'] = distanciaMaxima.toString();
      if (fechaInicio != null) queryParams['fecha_inicio'] = fechaInicio.toIso8601String();
      if (fechaFin != null) queryParams['fecha_fin'] = fechaFin.toIso8601String();
      if (disponible != null) queryParams['disponible'] = disponible.toString();
      if (organizacion != null) queryParams['organizacion'] = organizacion;

      final uri = Uri.parse('$_baseUrl$_filtrosEndpoint').replace(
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
        final List<dynamic> actividadesJson = data['actividades'] ?? [];
        
        return actividadesJson.map((json) => UbicacionActividad.fromMap(json)).toList();
      } else {
        throw Exception('Error al filtrar actividades: ${response.statusCode}');
      }
    } catch (e) {
      print('Error en filtrarActividades: $e');
      return [];
    }
  }

  /// Busca actividades por nombre o descripción
  Future<List<UbicacionActividad>> buscarActividades(String query) async {
    try {
      final ubicacionActual = await _baseService.getCurrentLocation();
      
      final queryParams = {
        'q': query,
        if (ubicacionActual != null) ...{
          'lat': ubicacionActual.latitude.toString(),
          'lng': ubicacionActual.longitude.toString(),
        },
      };

      final uri = Uri.parse('$_baseUrl$_actividadesEndpoint/buscar').replace(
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
        final List<dynamic> actividadesJson = data['actividades'] ?? [];
        
        return actividadesJson.map((json) => UbicacionActividad.fromMap(json)).toList();
      } else {
        throw Exception('Error en búsqueda: ${response.statusCode}');
      }
    } catch (e) {
      print('Error en buscarActividades: $e');
      return [];
    }
  }

  /// Calcula distancias para una lista de actividades
  Future<List<UbicacionActividad>> calcularDistanciasActividades(
    List<UbicacionActividad> actividades,
  ) async {
    try {
      final ubicacionActual = await _baseService.getCurrentLocation();
      if (ubicacionActual == null) return actividades;

      final actividadesConDistancia = <UbicacionActividad>[];

      for (final actividad in actividades) {
        final distancia = _baseService.calculateDistance(
          ubicacionActual.latitude,
          ubicacionActual.longitude,
          actividad.latitude,
          actividad.longitude,
        );

        // Crear nueva instancia con distancia calculada
        final actividadConDistancia = UbicacionActividad(
          id: actividad.id,
          nombre: actividad.nombre,
          categoria: actividad.categoria,
          latitude: actividad.latitude,
          longitude: actividad.longitude,
          direccion: actividad.direccion,
          organizacion: actividad.organizacion,
          fechaInicio: actividad.fechaInicio,
          fechaFin: actividad.fechaFin,
          cupoMaximo: actividad.cupoMaximo,
          participantesActuales: actividad.participantesActuales,
          imagen: actividad.imagen,
          esGratuita: actividad.esGratuita,
          precio: actividad.precio,
          distanciaKm: distancia,
        );

        actividadesConDistancia.add(actividadConDistancia);
      }

      // Ordenar por distancia
      actividadesConDistancia.sort((a, b) => 
        (a.distanciaKm ?? double.infinity).compareTo(b.distanciaKm ?? double.infinity)
      );

      return actividadesConDistancia;
    } catch (e) {
      print('Error en calcularDistanciasActividades: $e');
      return actividades;
    }
  }

  /// Obtiene actividades populares en el área
  Future<List<UbicacionActividad>> obtenerActividadesPopulares({
    double radioKm = 10.0,
    int limite = 10,
  }) async {
    try {
      final ubicacionActual = await _baseService.getCurrentLocation();
      if (ubicacionActual == null) {
        throw Exception('No se pudo obtener la ubicación actual');
      }

      final queryParams = {
        'lat': ubicacionActual.latitude.toString(),
        'lng': ubicacionActual.longitude.toString(),
        'radio': radioKm.toString(),
        'limite': limite.toString(),
        'orden': 'popularidad',
      };

      final uri = Uri.parse('$_baseUrl$_actividadesEndpoint/populares').replace(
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
        final List<dynamic> actividadesJson = data['actividades'] ?? [];
        
        return actividadesJson.map((json) => UbicacionActividad.fromMap(json)).toList();
      } else {
        throw Exception('Error al obtener actividades populares: ${response.statusCode}');
      }
    } catch (e) {
      print('Error en obtenerActividadesPopulares: $e');
      return [];
    }
  }

  /// Registra al usuario en una actividad
  Future<bool> registrarseEnActividad(String actividadId) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl$_actividadesEndpoint/$actividadId/registro'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${await _getAuthToken()}',
        },
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Error en registrarseEnActividad: $e');
      return false;
    }
  }

  /// Cancela el registro del usuario en una actividad
  Future<bool> cancelarRegistro(String actividadId) async {
    try {
      final response = await http.delete(
        Uri.parse('$_baseUrl$_actividadesEndpoint/$actividadId/registro'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${await _getAuthToken()}',
        },
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Error en cancelarRegistro: $e');
      return false;
    }
  }

  /// Obtiene el token de autenticación
  Future<String> _getAuthToken() async {
    // TODO: Implementar obtención del token de autenticación real
    return 'token_placeholder';
  }


}
