// lib/features/conversacion_aura/domain/entities/mensaje_chat.dart

class MensajeChat {
  final String id;
  final String conversacionId;
  final String contenido;
  final bool esUsuario;
  final DateTime timestamp;

  MensajeChat({
    required this.id,
    required this.conversacionId,
    required this.contenido,
    required this.esUsuario,
    required this.timestamp,
  });
}
