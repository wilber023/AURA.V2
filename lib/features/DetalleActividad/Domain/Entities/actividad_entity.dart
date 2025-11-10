// lib/features/detalle_actividad/domain/entities/actividad_entity.dart

class ActividadEntity {
  final String id;
  final String titulo;
  final String organizacion;
  final String imagen;
  final double rating;
  final int resenas;
  final String descripcion;
  final String direccion;
  final String horarios;
  final String costo;
  final String rangoEdad;
  final List<ResenaEntity> listaResenas;

  ActividadEntity({
    required this.id,
    required this.titulo,
    required this.organizacion,
    required this.imagen,
    required this.rating,
    required this.resenas,
    required this.descripcion,
    required this.direccion,
    required this.horarios,
    required this.costo,
    required this.rangoEdad,
    required this.listaResenas,
  });
}

class ResenaEntity {
  final String nombre;
  final int rating;
  final String comentario;
  final String? avatarUrl;

  ResenaEntity({
    required this.nombre,
    required this.rating,
    required this.comentario,
    this.avatarUrl,
  });
}
