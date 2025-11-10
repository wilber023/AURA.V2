// lib/features/conversacion_aura/data/datasources/conversacion_local_datasource.dart

import '../models/mensaje_chat_model.dart';

abstract class ConversacionLocalDataSource {
  Future<List<MensajeChatModel>> obtenerTodosMensajes();
  Future<void> eliminarMensajesPorConversacion(String conversacionId);
  Future<void> guardarMensaje(MensajeChatModel mensaje);
  Future<List<MensajeChatModel>> obtenerMensajesPorConversacion(String conversacionId);
}

// Implementación (ejemplo con datos mock o SharedPreferences/SQLite)
class ConversacionLocalDataSourceImpl implements ConversacionLocalDataSource {
  
  @override
  Future<List<MensajeChatModel>> obtenerTodosMensajes() async {
    // TODO: Implementar con SharedPreferences o SQLite
    // Por ahora retorna lista vacía
    return [];
  }

  @override
  Future<void> eliminarMensajesPorConversacion(String conversacionId) async {
    // TODO: Implementar eliminación en almacenamiento local
  }

  @override
  Future<void> guardarMensaje(MensajeChatModel mensaje) async {
    // TODO: Implementar guardado en almacenamiento local
  }

  @override
  Future<List<MensajeChatModel>> obtenerMensajesPorConversacion(String conversacionId) async {
    // TODO: Implementar obtención desde almacenamiento local
    return [];
  }
}
