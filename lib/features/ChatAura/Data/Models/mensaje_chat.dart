// lib/features/chat/data/models/mensaje_chat.dart

import 'package:aura_movil/features/ChatAura/Domain/Entities/mensaje_entity.dart';
 

enum NivelRiesgo {
  bajo,
  medio,
  alto;

  static NivelRiesgo analizar(String mensaje) {
    final mensajeLower = mensaje.toLowerCase();
    
    // Palabras de alto riesgo
    final palabrasAltoRiesgo = [
      'suicidio', 'matarme', 'acabar con todo', 'no quiero vivir',
      'terminar con mi vida', 'quitarme la vida'
    ];
    
    // Palabras de riesgo medio
    final palabrasRiesgoMedio = [
      'triste', 'deprimido', 'ansiedad', 'solo', 'vacío',
      'desesperado', 'angustia', 'sin esperanza'
    ];
    
    for (var palabra in palabrasAltoRiesgo) {
      if (mensajeLower.contains(palabra)) {
        return NivelRiesgo.alto;
      }
    }
    
    for (var palabra in palabrasRiesgoMedio) {
      if (mensajeLower.contains(palabra)) {
        return NivelRiesgo.medio;
      }
    }
    
    return NivelRiesgo.bajo;
  }

  static String generarRespuesta(NivelRiesgo nivel) {
    switch (nivel) {
      case NivelRiesgo.alto:
        return 'Entiendo que estás pasando por un momento muy difícil. Es importante que hables con un profesional de inmediato. ¿Puedo ayudarte a encontrar recursos de ayuda?';
      case NivelRiesgo.medio:
        return 'Noto que estás pasando por momentos difíciles. Cuéntame más sobre cómo te sientes. Recuerda que no estás solo/a en esto.';
      case NivelRiesgo.bajo:
        return 'Te escucho. ¿Qué más te gustaría compartir conmigo?';
    }
  }
}

class MensajeChat {
  final String id;
  final String contenido;
  final bool esUsuario;
  final DateTime timestamp;
  final NivelRiesgo? nivelRiesgo;

  MensajeChat({
    required this.id,
    required this.contenido,
    required this.esUsuario,
    required this.timestamp,
    this.nivelRiesgo,
  });

  // Conversión a entidad de dominio
  MensajeEntity toEntity() {
    return MensajeEntity(
      id: id,
      contenido: contenido,
      esUsuario: esUsuario,
      timestamp: timestamp,
      nivelRiesgo: nivelRiesgo?.name,
    );
  }

  // Creación desde entidad de dominio
  factory MensajeChat.fromEntity(MensajeEntity entity) {
    return MensajeChat(
      id: entity.id,
      contenido: entity.contenido,
      esUsuario: entity.esUsuario,
      timestamp: entity.timestamp,
      nivelRiesgo: entity.nivelRiesgo != null 
          ? NivelRiesgo.values.firstWhere((e) => e.name == entity.nivelRiesgo)
          : null,
    );
  }

  // Conversión a Map para almacenamiento
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'contenido': contenido,
      'esUsuario': esUsuario,
      'timestamp': timestamp.toIso8601String(),
      'nivelRiesgo': nivelRiesgo?.name,
    };
  }

  // Creación desde Map
  factory MensajeChat.fromJson(Map<String, dynamic> json) {
    return MensajeChat(
      id: json['id'],
      contenido: json['contenido'],
      esUsuario: json['esUsuario'],
      timestamp: DateTime.parse(json['timestamp']),
      nivelRiesgo: json['nivelRiesgo'] != null
          ? NivelRiesgo.values.firstWhere((e) => e.name == json['nivelRiesgo'])
          : null,
    );
  }
}
