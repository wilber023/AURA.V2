// lib/features/chat/domain/entities/mensaje_entity.dart

class MensajeEntity {
  final String id;
  final String contenido;
  final bool esUsuario;
  final DateTime timestamp;
  final String? nivelRiesgo;

  MensajeEntity({
    required this.id,
    required this.contenido,
    required this.esUsuario,
    required this.timestamp,
    this.nivelRiesgo,
  });
}
