// lib/features/conversacion_aura/domain/repositories/conversacion_repository.dart

import '../Entities/mensaje_chat.dart';

abstract class ConversacionRepository {
  Future<Map<String, List<MensajeChat>>> obtenerTodasConversaciones();
  Future<void> eliminarConversacion(String conversacionId);
  Future<String> crearNuevaConversacion();
  Future<List<MensajeChat>> obtenerMensajesPorConversacion(String conversacionId);
}
