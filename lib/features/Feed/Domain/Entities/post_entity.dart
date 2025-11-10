// lib/features/Feed/Domain/Entities/post_entity.dart

class PostEntity {
  final String id;
  final String usuario;
  final String avatar;
  final String tiempo;
  final String contenido;
  final String? imagen;
  final int likes;
  final int comentarios;
  final String? ubicacion;
  final String categoria;
  final bool liked;

  PostEntity({
    required this.id,
    required this.usuario,
    required this.avatar,
    required this.tiempo,
    required this.contenido,
    this.imagen,
    required this.likes,
    required this.comentarios,
    this.ubicacion,
    required this.categoria,
    required this.liked,
  });

  PostEntity copyWith({
    String? id,
    String? usuario,
    String? avatar,
    String? tiempo,
    String? contenido,
    String? imagen,
    int? likes,
    int? comentarios,
    String? ubicacion,
    String? categoria,
    bool? liked,
  }) {
    return PostEntity(
      id: id ?? this.id,
      usuario: usuario ?? this.usuario,
      avatar: avatar ?? this.avatar,
      tiempo: tiempo ?? this.tiempo,
      contenido: contenido ?? this.contenido,
      imagen: imagen ?? this.imagen,
      likes: likes ?? this.likes,
      comentarios: comentarios ?? this.comentarios,
      ubicacion: ubicacion ?? this.ubicacion,
      categoria: categoria ?? this.categoria,
      liked: liked ?? this.liked,
    );
  }
}
