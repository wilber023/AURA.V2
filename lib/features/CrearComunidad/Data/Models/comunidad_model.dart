import '../../domain/entities/comunidad.dart';

class ComunidadModel extends Comunidad {
  ComunidadModel({
    super.id,
    required super.nombre,
    required super.descripcion,
    required super.imagenUrl,
    required super.categoria,
    required super.tags,
    required super.esPublica,
    required super.fechaCreacion,
  });

  factory ComunidadModel.fromJson(Map<String, dynamic> json) {
    return ComunidadModel(
      id: json['id'] as String?,
      nombre: json['nombre'] as String,
      descripcion: json['descripcion'] as String,
      imagenUrl: json['imagenUrl'] as String,
      categoria: json['categoria'] as String,
      tags: List<String>.from(json['tags'] as List),
      esPublica: json['esPublica'] as bool,
      fechaCreacion: DateTime.parse(json['fechaCreacion'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'imagenUrl': imagenUrl,
      'categoria': categoria,
      'tags': tags,
      'esPublica': esPublica,
      'fechaCreacion': fechaCreacion.toIso8601String(),
    };
  }

  factory ComunidadModel.fromEntity(Comunidad comunidad) {
    return ComunidadModel(
      id: comunidad.id,
      nombre: comunidad.nombre,
      descripcion: comunidad.descripcion,
      imagenUrl: comunidad.imagenUrl,
      categoria: comunidad.categoria,
      tags: comunidad.tags,
      esPublica: comunidad.esPublica,
      fechaCreacion: comunidad.fechaCreacion,
    );
  }

  Comunidad toEntity() {
    return Comunidad(
      id: id,
      nombre: nombre,
      descripcion: descripcion,
      imagenUrl: imagenUrl,
      categoria: categoria,
      tags: tags,
      esPublica: esPublica,
      fechaCreacion: fechaCreacion,
    );
  }
}
