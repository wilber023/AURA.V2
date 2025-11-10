// lib/features/actividades/domain/entities/actividad_entity.dart

class ActividadEntity {
  final String id;
  final String titulo;
  final String organizacion;
  final String imagen;
  final String distancia;
  final double rating;
  final int resenas;
  final List<String> tags;
  final String categoria;

  ActividadEntity({
    required this.id,
    required this.titulo,
    required this.organizacion,
    required this.imagen,
    required this.distancia,
    required this.rating,
    required this.resenas,
    required this.tags,
    required this.categoria,
  });
}
