import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'ubicacion_models.dart';

/// Servicio base de geolocalización para la aplicación AURA
/// Contiene funcionalidades core de GPS, permisos y ubicación básica
class UbicacionBaseService {
  static const MethodChannel _channel = MethodChannel('ubicacion_user');
  
  // Singleton pattern
  static final UbicacionBaseService _instance = UbicacionBaseService._internal();
  factory UbicacionBaseService() => _instance;
  UbicacionBaseService._internal();

  // Estado del servicio
  bool _isLocationEnabled = false;
  bool _hasPermission = false;
  UbicacionData? _currentLocation;
  StreamController<UbicacionData>? _locationStreamController;

  // Configuración por defecto para Chiapas
  static const double _defaultLatitude = 16.7516; // Tuxtla Gutiérrez
  static const double _defaultLongitude = -93.1161;
  static const Duration _locationTimeout = Duration(seconds: 30);
  static const Duration _updateInterval = Duration(seconds: 10);

  // Getters públicos
  UbicacionData? get currentLocation => _currentLocation;
  bool get hasPermission => _hasPermission;
  bool get isLocationEnabled => _isLocationEnabled;

  /// Inicializa el servicio de ubicación
  Future<bool> initialize() async {
    try {
      await _checkLocationServices();
      await _requestPermissions();
      
      if (_hasPermission && _isLocationEnabled) {
        await getCurrentLocation();
        return true;
      }
      
      return false;
    } catch (e) {
      debugPrint('Error inicializando servicio de ubicación: $e');
      return false;
    }
  }

  /// Verifica si los servicios de ubicación están habilitados
  Future<void> _checkLocationServices() async {
    try {
      final bool isEnabled = await _channel.invokeMethod('isLocationServiceEnabled');
      _isLocationEnabled = isEnabled;
    } on PlatformException catch (e) {
      debugPrint('Error verificando servicios de ubicación: $e');
      _isLocationEnabled = false;
    }
  }

  /// Solicita permisos de ubicación
  Future<void> _requestPermissions() async {
    try {
      final String permission = await _channel.invokeMethod('requestLocationPermission');
      _hasPermission = permission == 'granted' || permission == 'always';
    } on PlatformException catch (e) {
      debugPrint('Error solicitando permisos: $e');
      _hasPermission = false;
    }
  }

  /// Obtiene la ubicación actual del usuario
  Future<UbicacionData?> getCurrentLocation({bool forceUpdate = false}) async {
    if (!forceUpdate && _currentLocation != null) {
      return _currentLocation;
    }

    if (!_hasPermission || !_isLocationEnabled) {
      return _getDefaultLocation();
    }

    try {
      final Map<dynamic, dynamic> locationData = await _channel
          .invokeMethod('getCurrentLocation')
          .timeout(_locationTimeout);

      _currentLocation = UbicacionData.fromMap(locationData.cast<String, dynamic>());
      return _currentLocation;
    } on TimeoutException {
      debugPrint('Timeout obteniendo ubicación');
      return _getDefaultLocation();
    } on PlatformException catch (e) {
      debugPrint('Error obteniendo ubicación: $e');
      return _getDefaultLocation();
    }
  }

  /// Inicia el seguimiento continuo de ubicación
  Stream<UbicacionData> startLocationTracking() {
    _locationStreamController?.close();
    _locationStreamController = StreamController<UbicacionData>.broadcast();

    Timer.periodic(_updateInterval, (timer) async {
      if (!_locationStreamController!.isClosed) {
        final location = await getCurrentLocation(forceUpdate: true);
        if (location != null) {
          _locationStreamController!.add(location);
        }
      } else {
        timer.cancel();
      }
    });

    return _locationStreamController!.stream;
  }

  /// Detiene el seguimiento de ubicación
  void stopLocationTracking() {
    _locationStreamController?.close();
    _locationStreamController = null;
  }

  /// Calcula la distancia entre dos puntos en kilómetros usando la fórmula de Haversine
  double calculateDistance(
    double lat1, double lon1,
    double lat2, double lon2,
  ) {
    const double earthRadius = 6371; // Radio de la Tierra en km
    
    final double dLat = _degreesToRadians(lat2 - lat1);
    final double dLon = _degreesToRadians(lon2 - lon1);
    
    final double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(lat1)) * cos(_degreesToRadians(lat2)) *
        sin(dLon / 2) * sin(dLon / 2);
    
    final double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    
    return earthRadius * c;
  }

  /// Calcula la distancia desde la ubicación actual a un punto
  String getDistanceString(double targetLat, double targetLon) {
    if (_currentLocation == null) {
      return 'Ubicación no disponible';
    }

    final double distance = calculateDistance(
      _currentLocation!.latitude,
      _currentLocation!.longitude,
      targetLat,
      targetLon,
    );

    return _formatDistance(distance);
  }

  /// Obtiene la dirección aproximada basada en coordenadas
  Future<String> getAddressFromCoordinates(double lat, double lon) async {
    try {
      final Map<dynamic, dynamic> addressData = await _channel.invokeMethod(
        'getAddressFromCoordinates',
        {'latitude': lat, 'longitude': lon},
      );

      return _formatAddress(addressData.cast<String, dynamic>());
    } on PlatformException catch (e) {
      debugPrint('Error obteniendo dirección: $e');
      return 'Ubicación desconocida';
    }
  }

  /// Verifica si el usuario está dentro de un área específica
  bool isWithinArea({
    required double centerLat,
    required double centerLon,
    required double radiusKm,
  }) {
    if (_currentLocation == null) return false;

    final double distance = calculateDistance(
      _currentLocation!.latitude,
      _currentLocation!.longitude,
      centerLat,
      centerLon,
    );

    return distance <= radiusKm;
  }

  /// Busca lugares cercanos genéricos por categoría
  Future<List<LugarCercano>> searchNearbyPlaces({
    required String category,
    double? radius,
    int? limit,
  }) async {
    if (_currentLocation == null) {
      return [];
    }

    try {
      final List<dynamic> placesData = await _channel.invokeMethod(
        'searchNearbyPlaces',
        {
          'latitude': _currentLocation!.latitude,
          'longitude': _currentLocation!.longitude,
          'category': category,
          'radius': radius ?? 5000, // 5km por defecto
          'limit': limit ?? 20,
        },
      );

      return placesData
          .map((data) => LugarCercano.fromMap(data.cast<String, dynamic>()))
          .toList();
    } on PlatformException catch (e) {
      debugPrint('Error buscando lugares cercanos: $e');
      return [];
    }
  }

  /// Valida coordenadas de ubicación
  bool isValidLocation(double lat, double lon) {
    return lat >= -90 && lat <= 90 && lon >= -180 && lon <= 180;
  }

  /// Obtiene coordenadas de una dirección (geocoding)
  Future<UbicacionData?> getLocationFromAddress(String address) async {
    try {
      final Map<dynamic, dynamic> locationData = await _channel.invokeMethod(
        'getLocationFromAddress',
        {'address': address},
      );

      return UbicacionData.fromMap(locationData.cast<String, dynamic>());
    } on PlatformException catch (e) {
      debugPrint('Error obteniendo ubicación de dirección: $e');
      return null;
    }
  }

  /// Calcula el punto medio entre múltiples ubicaciones
  UbicacionData? calculateCenterPoint(List<UbicacionData> locations) {
    if (locations.isEmpty) return null;
    if (locations.length == 1) return locations.first;

    double sumLat = 0;
    double sumLon = 0;

    for (var location in locations) {
      sumLat += location.latitude;
      sumLon += location.longitude;
    }

    return UbicacionData(
      latitude: sumLat / locations.length,
      longitude: sumLon / locations.length,
      accuracy: 0,
      altitude: 0,
      timestamp: DateTime.now(),
      address: 'Punto centro',
    );
  }

  /// Obtiene las coordenadas de los límites de Chiapas para validación
  Map<String, double> get chiapasBounds => {
    'northLat': 17.9988,
    'southLat': 14.5524,
    'eastLon': -90.2295,
    'westLon': -94.1089,
  };

  /// Verifica si una ubicación está en Chiapas
  bool isInChiapas(double lat, double lon) {
    final bounds = chiapasBounds;
    return lat >= bounds['southLat']! && 
           lat <= bounds['northLat']! &&
           lon >= bounds['westLon']! && 
           lon <= bounds['eastLon']!;
  }

  /// Libera recursos
  void dispose() {
    stopLocationTracking();
  }

  // === MÉTODOS PRIVADOS ===

  UbicacionData _getDefaultLocation() {
    return UbicacionData(
      latitude: _defaultLatitude,
      longitude: _defaultLongitude,
      accuracy: 0,
      altitude: 0,
      timestamp: DateTime.now(),
      address: 'Tuxtla Gutiérrez, Chiapas',
    );
  }

  double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }

  String _formatDistance(double distanceKm) {
    if (distanceKm < 1) {
      return '${(distanceKm * 1000).round()} m';
    } else if (distanceKm < 10) {
      return '${distanceKm.toStringAsFixed(1)} km';
    } else {
      return '${distanceKm.round()} km';
    }
  }

  String _formatAddress(Map<String, dynamic> addressData) {
    final List<String> addressParts = [];
    
    if (addressData['locality'] != null) {
      addressParts.add(addressData['locality']);
    }
    if (addressData['subAdministrativeArea'] != null) {
      addressParts.add(addressData['subAdministrativeArea']);
    }
    if (addressData['administrativeArea'] != null) {
      addressParts.add(addressData['administrativeArea']);
    }

    return addressParts.isEmpty ? 'Ubicación desconocida' : addressParts.join(', ');
  }
}
