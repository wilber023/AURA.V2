// lib/features/actividades/data/models/actividad_model.dart

import '../../Domain/Entities/actividad_entity.dart';

class ActividadModel extends ActividadEntity {
  ActividadModel({
    required super.id,
    required super.titulo,
    required super.organizacion,
    required super.imagen,
    required super.distancia,
    required super.rating,
    required super.resenas,
    required super.tags,
    required super.categoria,
  });

  factory ActividadModel.fromJson(Map<String, dynamic> json) {
    return ActividadModel(
      id: json['id']?.toString() ?? json['titulo']?.toString() ?? '',
      titulo: json['titulo'] as String,
      organizacion: json['organizacion'] as String,
      imagen: json['imagen'] as String,
      distancia: json['distancia'] as String,
      rating: (json['rating'] as num).toDouble(),
      resenas: json['resenas'] as int,
      tags: List<String>.from(json['tags'] as List),
      categoria: json['categoria'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'organizacion': organizacion,
      'imagen': imagen,
      'distancia': distancia,
      'rating': rating,
      'resenas': resenas,
      'tags': tags,
      'categoria': categoria,
    };
  }
}
