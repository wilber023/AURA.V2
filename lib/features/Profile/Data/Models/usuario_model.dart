import '../../Domain/Entities/usuario.dart';

class UsuarioModel extends Usuario {
  UsuarioModel({
    required super.id,
    required super.username,
    required super.email,
  });

  factory UsuarioModel.fromJson(Map<String, dynamic> json) {
    return UsuarioModel(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
    };
  }

  // Método para convertir desde la respuesta de la API Social
  factory UsuarioModel.fromApiJson(Map<String, dynamic> json) {
    return UsuarioModel(
      id: json['id']?.toString() ?? '',
      username: json['display_name'] ?? json['user_id'] ?? '',
      email: json['email'] ?? '', // La API Social podría no tener email
    );
  }

  // Método para crear request de perfil
  Map<String, dynamic> toCreateProfileRequest() {
    return {
      'display_name': username,
      'bio': null,
      'avatar_url': null,
      'cover_image_url': null,
      'birth_date': null,
      'location': null,
      'website': null,
      'interests': <String>[],
      'is_private': false,
    };
  }

  factory UsuarioModel.fromEntity(Usuario entity) {
    return UsuarioModel(
      id: entity.id,
      username: entity.username,
      email: entity.email,
    );
  }
}
