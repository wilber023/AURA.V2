// lib/features/chat/data/datasource/chat_local_datasource.dart

import '../Models/mensaje_chat.dart';

abstract class ChatLocalDataSource {
  Future<List<MensajeChat>> obtenerMensajes(String conversacionId);
  Future<void> guardarMensaje(MensajeChat mensaje, String conversacionId);
  Future<void> eliminarConversacion(String conversacionId);
  Future<Map<String, List<MensajeChat>>> obtenerTodasConversaciones();
}

class ChatLocalDataSourceImpl implements ChatLocalDataSource {
  // Simulación de almacenamiento local (reemplazar con SharedPreferences o Hive)
  final Map<String, List<MensajeChat>> _conversaciones = {};

  @override
  Future<List<MensajeChat>> obtenerMensajes(String conversacionId) async {
    return _conversaciones[conversacionId] ?? [];
  }

  @override
  Future<void> guardarMensaje(MensajeChat mensaje, String conversacionId) async {
    if (!_conversaciones.containsKey(conversacionId)) {
      _conversaciones[conversacionId] = [];
    }
    _conversaciones[conversacionId]!.add(mensaje);
  }

  @override
  Future<void> eliminarConversacion(String conversacionId) async {
    _conversaciones.remove(conversacionId);
  }

  @override
  Future<Map<String, List<MensajeChat>>> obtenerTodasConversaciones() async {
    return Map.from(_conversaciones);
  }
}
