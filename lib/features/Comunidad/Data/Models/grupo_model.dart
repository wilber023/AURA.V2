import 'package:aura_movil/features/Comunidad/Domain/Entities/grupo_entity.dart';

class GrupoModel extends GrupoEntity {
  GrupoModel({
    required super.nombre,
    required super.miembros,
    required super.imagen,
    required super.descripcion,
    super.ultimaActividad,
    super.categoria,
  });

  factory GrupoModel.fromJson(Map<String, dynamic> json) {
    return GrupoModel(
      nombre: json['nombre'] ?? '',
      miembros: json['miembros'] ?? 0,
      imagen: json['imagen'] ?? '',
      descripcion: json['descripcion'] ?? '',
      ultimaActividad: json['ultimaActividad'],
      categoria: json['categoria'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'miembros': miembros,
      'imagen': imagen,
      'descripcion': descripcion,
      'ultimaActividad': ultimaActividad,
      'categoria': categoria,
    };
  }

  GrupoEntity toEntity() {
    return GrupoEntity(
      nombre: nombre,
      miembros: miembros,
      imagen: imagen,
      descripcion: descripcion,
      ultimaActividad: ultimaActividad,
      categoria: categoria,
    );
  }
}
