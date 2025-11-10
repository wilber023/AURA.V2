/// Modelos de datos para el sistema de geolocalización de AURA
/// Contiene todas las clases y enums relacionados con ubicación

/// Modelo de datos para la ubicación del usuario
class UbicacionData {
  final double latitude;
  final double longitude;
  final double accuracy;
  final double altitude;
  final DateTime timestamp;
  final String? address;

  UbicacionData({
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    required this.altitude,
    required this.timestamp,
    this.address,
  });

  factory UbicacionData.fromMap(Map<String, dynamic> map) {
    return UbicacionData(
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
      accuracy: map['accuracy']?.toDouble() ?? 0.0,
      altitude: map['altitude']?.toDouble() ?? 0.0,
      timestamp: DateTime.fromMillisecondsSinceEpoch(
        map['timestamp']?.toInt() ?? DateTime.now().millisecondsSinceEpoch,
      ),
      address: map['address'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'accuracy': accuracy,
      'altitude': altitude,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'address': address,
    };
  }

  /// Copia la ubicación con nuevos valores opcionales
  UbicacionData copyWith({
    double? latitude,
    double? longitude,
    double? accuracy,
    double? altitude,
    DateTime? timestamp,
    String? address,
  }) {
    return UbicacionData(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      accuracy: accuracy ?? this.accuracy,
      altitude: altitude ?? this.altitude,
      timestamp: timestamp ?? this.timestamp,
      address: address ?? this.address,
    );
  }

  @override
  String toString() {
    return 'UbicacionData(lat: $latitude, lon: $longitude, address: $address)';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UbicacionData &&
          runtimeType == other.runtimeType &&
          latitude == other.latitude &&
          longitude == other.longitude;

  @override
  int get hashCode => latitude.hashCode ^ longitude.hashCode;
}

/// Modelo para lugares cercanos genéricos
class LugarCercano {
  final String id;
  final String nombre;
  final String categoria;
  final double latitude;
  final double longitude;
  final String? direccion;
  final double? rating;
  final String? telefono;
  final String? descripcion;
  final String? imagen;
  double? distanciaKm;

  LugarCercano({
    required this.id,
    required this.nombre,
    required this.categoria,
    required this.latitude,
    required this.longitude,
    this.direccion,
    this.rating,
    this.telefono,
    this.descripcion,
    this.imagen,
    this.distanciaKm,
  });

  factory LugarCercano.fromMap(Map<String, dynamic> map) {
    return LugarCercano(
      id: map['id'] ?? '',
      nombre: map['nombre'] ?? '',
      categoria: map['categoria'] ?? '',
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
      direccion: map['direccion'],
      rating: map['rating']?.toDouble(),
      telefono: map['telefono'],
      descripcion: map['descripcion'],
      imagen: map['imagen'],
      distanciaKm: map['distanciaKm']?.toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'categoria': categoria,
      'latitude': latitude,
      'longitude': longitude,
      'direccion': direccion,
      'rating': rating,
      'telefono': telefono,
      'descripcion': descripcion,
      'imagen': imagen,
      'distanciaKm': distanciaKm,
    };
  }
}

/// Modelo específico para ubicaciones de actividades
class UbicacionActividad {
  final String id;
  final String nombre;
  final String categoria;
  final double latitude;
  final double longitude;
  final String direccion;
  final String? organizacion;
  final DateTime? fechaInicio;
  final DateTime? fechaFin;
  final int? cupoMaximo;
  final int? participantesActuales;
  final String? imagen;
  final bool? esGratuita;
  final double? precio;
  double? distanciaKm;

  UbicacionActividad({
    required this.id,
    required this.nombre,
    required this.categoria,
    required this.latitude,
    required this.longitude,
    required this.direccion,
    this.organizacion,
    this.fechaInicio,
    this.fechaFin,
    this.cupoMaximo,
    this.participantesActuales,
    this.imagen,
    this.esGratuita,
    this.precio,
    this.distanciaKm,
  });

  factory UbicacionActividad.fromMap(Map<String, dynamic> map) {
    return UbicacionActividad(
      id: map['id'] ?? '',
      nombre: map['nombre'] ?? '',
      categoria: map['categoria'] ?? '',
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
      direccion: map['direccion'] ?? '',
      organizacion: map['organizacion'],
      fechaInicio: map['fechaInicio'] != null 
          ? DateTime.parse(map['fechaInicio']) 
          : null,
      fechaFin: map['fechaFin'] != null 
          ? DateTime.parse(map['fechaFin']) 
          : null,
      cupoMaximo: map['cupoMaximo']?.toInt(),
      participantesActuales: map['participantesActuales']?.toInt(),
      imagen: map['imagen'],
      esGratuita: map['esGratuita'],
      precio: map['precio']?.toDouble(),
      distanciaKm: map['distanciaKm']?.toDouble(),
    );
  }

  String get distanciaTexto {
    if (distanciaKm == null) return '';
    
    if (distanciaKm! < 1) {
      return 'A ${(distanciaKm! * 1000).round()} m';
    } else {
      return 'A ${distanciaKm!.toStringAsFixed(1)} km';
    }
  }

  bool get tieneCupoDisponible {
    if (cupoMaximo == null || participantesActuales == null) return true;
    return participantesActuales! < cupoMaximo!;
  }

  String get estadoCupo {
    if (cupoMaximo == null || participantesActuales == null) {
      return 'Cupo disponible';
    }
    
    final disponible = cupoMaximo! - participantesActuales!;
    if (disponible <= 0) return 'Cupo lleno';
    if (disponible <= 5) return 'Últimos $disponible lugares';
    return '$disponible lugares disponibles';
  }
}

/// Modelo para comunidades cercanas
class UbicacionComunidad {
  final String id;
  final String nombre;
  final String descripcion;
  final String categoria;
  final double latitude;
  final double longitude;
  final String? direccion;
  final int miembros;
  final bool esPublica;
  final String? imagen;
  final String? administrador;
  final List<String>? tags;
  double? distanciaKm;

  UbicacionComunidad({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.categoria,
    required this.latitude,
    required this.longitude,
    this.direccion,
    required this.miembros,
    required this.esPublica,
    this.imagen,
    this.administrador,
    this.tags,
    this.distanciaKm,
  });

  factory UbicacionComunidad.fromMap(Map<String, dynamic> map) {
    return UbicacionComunidad(
      id: map['id'] ?? '',
      nombre: map['nombre'] ?? '',
      descripcion: map['descripcion'] ?? '',
      categoria: map['categoria'] ?? '',
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
      direccion: map['direccion'],
      miembros: map['miembros']?.toInt() ?? 0,
      esPublica: map['esPublica'] ?? true,
      imagen: map['imagen'],
      administrador: map['administrador'],
      tags: map['tags'] != null ? List<String>.from(map['tags']) : null,
      distanciaKm: map['distanciaKm']?.toDouble(),
    );
  }

  String get miembrosTexto {
    if (miembros < 1000) {
      return '$miembros miembros';
    } else {
      return '${(miembros / 1000).toStringAsFixed(1)}k miembros';
    }
  }

  String get tipoTexto => esPublica ? 'Pública' : 'Privada';
}

/// Modelo para ubicaciones de posts en el feed
class UbicacionPost {
  final double? latitude;
  final double? longitude;
  final String? ciudad;
  final String? estado;
  final String? pais;
  final String? direccionCompleta;
  final bool mostrarUbicacion;

  UbicacionPost({
    this.latitude,
    this.longitude,
    this.ciudad,
    this.estado,
    this.pais,
    this.direccionCompleta,
    this.mostrarUbicacion = true,
  });

  factory UbicacionPost.fromMap(Map<String, dynamic> map) {
    return UbicacionPost(
      latitude: map['latitude']?.toDouble(),
      longitude: map['longitude']?.toDouble(),
      ciudad: map['ciudad'],
      estado: map['estado'],
      pais: map['pais'],
      direccionCompleta: map['direccionCompleta'],
      mostrarUbicacion: map['mostrarUbicacion'] ?? true,
    );
  }

  /// Genera el texto de ubicación para mostrar en posts
  String get textoUbicacion {
    if (!mostrarUbicacion) return '';
    
    if (direccionCompleta != null && direccionCompleta!.isNotEmpty) {
      return direccionCompleta!;
    }
    
    final partes = <String>[];
    if (ciudad != null && ciudad!.isNotEmpty) partes.add(ciudad!);
    if (estado != null && estado!.isNotEmpty) partes.add(estado!);
    
    return partes.isEmpty ? '' : partes.join(', ');
  }

  /// Versión corta de la ubicación (solo ciudad)
  String get textoCorto {
    return ciudad ?? '';
  }
}

/// Enumeración para tipos de ubicación
enum TipoUbicacion {
  casa,
  trabajo,
  escuela,
  favorito,
  temporal,
  actividad,
  comunidad,
}

/// Extensión para el enum de tipos de ubicación
extension TipoUbicacionExtension on TipoUbicacion {
  String get nombre {
    switch (this) {
      case TipoUbicacion.casa:
        return 'Casa';
      case TipoUbicacion.trabajo:
        return 'Trabajo';
      case TipoUbicacion.escuela:
        return 'Escuela';
      case TipoUbicacion.favorito:
        return 'Favorito';
      case TipoUbicacion.temporal:
        return 'Temporal';
      case TipoUbicacion.actividad:
        return 'Actividad';
      case TipoUbicacion.comunidad:
        return 'Comunidad';
    }
  }

  String get icono {
    switch (this) {
      case TipoUbicacion.casa:
        return '🏠';
      case TipoUbicacion.trabajo:
        return '🏢';
      case TipoUbicacion.escuela:
        return '🎓';
      case TipoUbicacion.favorito:
        return '⭐';
      case TipoUbicacion.temporal:
        return '📍';
      case TipoUbicacion.actividad:
        return '🎯';
      case TipoUbicacion.comunidad:
        return '👥';
    }
  }
}

/// Enumeración para categorías de actividades
enum CategoriaActividad {
  todas,
  deporte,
  arte,
  social,
  educativo,
  cultural,
  tecnologia,
  voluntariado,
  entretenimiento,
}

extension CategoriaActividadExtension on CategoriaActividad {
  String get nombre {
    switch (this) {
      case CategoriaActividad.todas:
        return 'Todas';
      case CategoriaActividad.deporte:
        return 'Deporte';
      case CategoriaActividad.arte:
        return 'Arte';
      case CategoriaActividad.social:
        return 'Social';
      case CategoriaActividad.educativo:
        return 'Educativo';
      case CategoriaActividad.cultural:
        return 'Cultural';
      case CategoriaActividad.tecnologia:
        return 'Tecnología';
      case CategoriaActividad.voluntariado:
        return 'Voluntariado';
      case CategoriaActividad.entretenimiento:
        return 'Entretenimiento';
    }
  }

  String get icono {
    switch (this) {
      case CategoriaActividad.todas:
        return '🌟';
      case CategoriaActividad.deporte:
        return '⚽';
      case CategoriaActividad.arte:
        return '🎨';
      case CategoriaActividad.social:
        return '👥';
      case CategoriaActividad.educativo:
        return '📚';
      case CategoriaActividad.cultural:
        return '🎭';
      case CategoriaActividad.tecnologia:
        return '💻';
      case CategoriaActividad.voluntariado:
        return '🤝';
      case CategoriaActividad.entretenimiento:
        return '🎪';
    }
  }
}

/// Configuración para búsquedas de ubicación
class ConfiguracionBusqueda {
  final double radioKm;
  final int limite;
  final bool incluirInactivos;
  final List<String>? categorias;
  final DateTime? fechaDesde;
  final DateTime? fechaHasta;

  const ConfiguracionBusqueda({
    this.radioKm = 10.0,
    this.limite = 20,
    this.incluirInactivos = false,
    this.categorias,
    this.fechaDesde,
    this.fechaHasta,
  });

  ConfiguracionBusqueda copyWith({
    double? radioKm,
    int? limite,
    bool? incluirInactivos,
    List<String>? categorias,
    DateTime? fechaDesde,
    DateTime? fechaHasta,
  }) {
    return ConfiguracionBusqueda(
      radioKm: radioKm ?? this.radioKm,
      limite: limite ?? this.limite,
      incluirInactivos: incluirInactivos ?? this.incluirInactivos,
      categorias: categorias ?? this.categorias,
      fechaDesde: fechaDesde ?? this.fechaDesde,
      fechaHasta: fechaHasta ?? this.fechaHasta,
    );
  }
}

/// Resultado de búsqueda con metadatos
class ResultadoBusqueda<T> {
  final List<T> elementos;
  final int total;
  final bool hayMas;
  final String? mensaje;

  const ResultadoBusqueda({
    required this.elementos,
    required this.total,
    this.hayMas = false,
    this.mensaje,
  });

  bool get tieneElementos => elementos.isNotEmpty;
  bool get estaVacio => elementos.isEmpty;
}
