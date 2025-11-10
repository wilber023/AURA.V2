// lib/features/detalle_actividad/data/models/actividad_model.dart

import 'package:aura_movil/features/DetalleActividad/Domain/Entities/actividad_entity.dart';


class ActividadModel extends ActividadEntity {
  ActividadModel({
    required super.id,
    required super.titulo,
    required super.organizacion,
    required super.imagen,
    required super.rating,
    required super.resenas,
    required super.descripcion,
    required super.direccion,
    required super.horarios,
    required super.costo,
    required super.rangoEdad,
    required super.listaResenas,
  });

  factory ActividadModel.fromJson(Map<String, dynamic> json) {
    return ActividadModel(
      id: json['id'] ?? '',
      titulo: json['titulo'] ?? '',
      organizacion: json['organizacion'] ?? '',
      imagen: json['imagen'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      resenas: json['resenas'] ?? 0,
      descripcion: json['descripcion'] ?? '',
      direccion: json['direccion'] ?? '',
      horarios: json['horarios'] ?? '',
      costo: json['costo'] ?? '',
      rangoEdad: json['rangoEdad'] ?? '',
      listaResenas: (json['listaResenas'] as List<dynamic>?)
              ?.map((e) => ResenaModel.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'organizacion': organizacion,
      'imagen': imagen,
      'rating': rating,
      'resenas': resenas,
      'descripcion': descripcion,
      'direccion': direccion,
      'horarios': horarios,
      'costo': costo,
      'rangoEdad': rangoEdad,
      'listaResenas': listaResenas.map((e) => (e as ResenaModel).toJson()).toList(),
    };
  }
}

class ResenaModel extends ResenaEntity {
  ResenaModel({
    required super.nombre,
    required super.rating,
    required super.comentario,
    super.avatarUrl,
  });

  factory ResenaModel.fromJson(Map<String, dynamic> json) {
    return ResenaModel(
      nombre: json['nombre'] ?? '',
      rating: json['rating'] ?? 0,
      comentario: json['comentario'] ?? '',
      avatarUrl: json['avatarUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'rating': rating,
      'comentario': comentario,
      'avatarUrl': avatarUrl,
    };
  }
}
