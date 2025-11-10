// lib/features/chat/domain/repositories/chat_repository.dart

import '../Entities/mensaje_entity.dart' as EntityMsg;

abstract class ChatRepository {
  Future<List<EntityMsg.MensajeEntity>> obtenerMensajes(String conversacionId);
  Future<void> guardarMensaje(EntityMsg.MensajeEntity mensaje, String conversacionId);
  Future<void> eliminarConversacion(String conversacionId);
  Future<Map<String, List<EntityMsg.MensajeEntity>>> obtenerTodasConversaciones();
  Future<EntityMsg.MensajeEntity> generarRespuestaIA(String mensaje, String conversacionId);
}
