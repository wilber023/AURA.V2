// lib/features/Feed/Data/Models/post_model.dart

import '../../Domain/Entities/post_entity.dart';

class PostModel extends PostEntity {
  PostModel({
    required super.id,
    required super.usuario,
    required super.avatar,
    required super.tiempo,
    required super.contenido,
    super.imagen,
    required super.likes,
    required super.comentarios,
    super.ubicacion,
    required super.categoria,
    required super.liked,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'],
      usuario: json['usuario'],
      avatar: json['avatar'],
      tiempo: json['tiempo'],
      contenido: json['contenido'],
      imagen: json['imagen'],
      likes: json['likes'],
      comentarios: json['comentarios'],
      ubicacion: json['ubicacion'],
      categoria: json['categoria'],
      liked: json['liked'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'usuario': usuario,
      'avatar': avatar,
      'tiempo': tiempo,
      'contenido': contenido,
      'imagen': imagen,
      'likes': likes,
      'comentarios': comentarios,
      'ubicacion': ubicacion,
      'categoria': categoria,
      'liked': liked,
    };
  }

  factory PostModel.fromEntity(PostEntity entity) {
    return PostModel(
      id: entity.id,
      usuario: entity.usuario,
      avatar: entity.avatar,
      tiempo: entity.tiempo,
      contenido: entity.contenido,
      imagen: entity.imagen,
      likes: entity.likes,
      comentarios: entity.comentarios,
      ubicacion: entity.ubicacion,
      categoria: entity.categoria,
      liked: entity.liked,
    );
  }

  // Método para convertir desde la respuesta de la API Social
  factory PostModel.fromApiJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id']?.toString() ?? '',
      usuario: json['author_name'] ?? 'Usuario',
      avatar: json['author_avatar'] ?? '👤',
      tiempo: _formatearTiempo(json['created_at']),
      contenido: json['content'] ?? '',
      imagen: json['image_urls']?.isNotEmpty == true ? json['image_urls'][0] : null,
      likes: json['likes_count'] ?? 0,
      comentarios: json['comments_count'] ?? 0,
      ubicacion: null, // La API no incluye ubicación, podría agregarse más tarde
      categoria: 'Público', // Por defecto público, podría determinarse por contexto
      liked: json['is_liked_by_current_user'] ?? false,
    );
  }

  static String _formatearTiempo(String? createdAt) {
    if (createdAt == null) return 'Ahora';
    
    try {
      final fecha = DateTime.parse(createdAt);
      final ahora = DateTime.now();
      final diferencia = ahora.difference(fecha);
      
      if (diferencia.inMinutes < 1) {
        return 'Ahora';
      } else if (diferencia.inMinutes < 60) {
        return '${diferencia.inMinutes}m';
      } else if (diferencia.inHours < 24) {
        return '${diferencia.inHours}h';
      } else {
        return '${diferencia.inDays}d';
      }
    } catch (e) {
      return 'Ahora';
    }
  }
}
