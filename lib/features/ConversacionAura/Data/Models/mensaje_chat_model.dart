// lib/features/conversacion_aura/data/models/mensaje_chat_model.dart

import '../../Domain/Entities/mensaje_chat.dart';

class MensajeChatModel extends MensajeChat {
  MensajeChatModel({
    required super.id,
    required super.conversacionId,
    required super.contenido,
    required super.esUsuario,
    required super.timestamp,
  });

  factory MensajeChatModel.fromJson(Map<String, dynamic> json) {
    return MensajeChatModel(
      id: json['id'] as String,
      conversacionId: json['conversacionId'] as String,
      contenido: json['contenido'] as String,
      esUsuario: json['esUsuario'] as bool,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'conversacionId': conversacionId,
      'contenido': contenido,
      'esUsuario': esUsuario,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  // Métodos para API del microservicio SOCIAL
  factory MensajeChatModel.fromApiJson(Map<String, dynamic> json) {
    return MensajeChatModel(
      id: json['id']?.toString() ?? '',
      conversacionId: json['conversation_id']?.toString() ?? '',
      contenido: json['content'] ?? json['message'] ?? '',
      esUsuario: json['is_user'] ?? json['from_user'] ?? false,
      timestamp: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toApiJson() {
    return {
      'id': id,
      'conversation_id': conversacionId,
      'content': contenido,
      'message': contenido,
      'is_user': esUsuario,
      'from_user': esUsuario,
      'created_at': timestamp.toIso8601String(),
    };
  }

  factory MensajeChatModel.fromEntity(MensajeChat entity) {
    return MensajeChatModel(
      id: entity.id,
      conversacionId: entity.conversacionId,
      contenido: entity.contenido,
      esUsuario: entity.esUsuario,
      timestamp: entity.timestamp,
    );
  }
}
