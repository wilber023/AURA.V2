// Archivo principal para geolocalización en AURA
// Punto de entrada único que expone todos los servicios de ubicación

// Importar servicios especializados
import 'ubicacion_base_service.dart';
import 'ubicacion_actividades_service.dart';  
import 'ubicacion_feed_service.dart';
import 'ubicacion_comunidades_service.dart';
import 'ubicacion_models.dart';

// Exportar para uso externo
export 'ubicacion_base_service.dart';
export 'ubicacion_actividades_service.dart';
export 'ubicacion_feed_service.dart';
export 'ubicacion_comunidades_service.dart';
export 'ubicacion_models.dart';

/// Clase facade que proporciona acceso unificado a todos los servicios de ubicación
/// Esta es la interfaz principal que deben usar las páginas de la aplicación
class UbicacionService {
  // Instancias de servicios especializados
  static final UbicacionBaseService _baseService = UbicacionBaseService();
  static final UbicacionActividadesService _actividadesService = UbicacionActividadesService();
  static final UbicacionFeedService _feedService = UbicacionFeedService();
  static final UbicacionComunidadesService _comunidadesService = UbicacionComunidadesService();

  // Singleton pattern
  static final UbicacionService _instance = UbicacionService._internal();
  factory UbicacionService() => _instance;
  UbicacionService._internal();

  // === ACCESO A SERVICIOS ESPECIALIZADOS ===

  /// Servicio base de geolocalización (GPS, permisos, coordenadas)
  UbicacionBaseService get base => _baseService;

  /// Servicio para página de Actividades (distancias, búsqueda de eventos)
  UbicacionActividadesService get actividades => _actividadesService;

  /// Servicio para página de Feed (ubicaciones en posts, formateo)
  UbicacionFeedService get feed => _feedService;

  /// Servicio para página de Comunidades (grupos cercanos, búsqueda social)
  UbicacionComunidadesService get comunidades => _comunidadesService;

  // === MÉTODOS DE CONVENIENCIA GLOBALES ===

  /// Inicializa todos los servicios de ubicación
  Future<bool> initializeAll() async {
    return await _baseService.initialize();
  }

  /// Obtiene la ubicación actual del usuario
  Future<UbicacionData?> getCurrentLocation() async {
    return await _baseService.getCurrentLocation();
  }

  /// Calcula distancia entre dos puntos
  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    return _baseService.calculateDistance(lat1, lon1, lat2, lon2);
  }

  /// Verifica si los servicios están disponibles
  bool get isAvailable => _baseService.hasPermission && _baseService.isLocationEnabled;

  /// Libera todos los recursos
  void dispose() {
    _baseService.dispose();
  }
}

