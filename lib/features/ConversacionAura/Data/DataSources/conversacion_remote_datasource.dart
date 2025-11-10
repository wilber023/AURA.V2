// lib/features/ConversacionAura/Data/DataSources/conversacion_remote_datasource.dart

import 'package:aura_movil/Core/Network/dio_client.dart';
import '../Models/mensaje_chat_model.dart';

abstract class ConversacionRemoteDataSource {
  Future<List<MensajeChatModel>> obtenerTodosMensajes();
  Future<List<MensajeChatModel>> obtenerMensajesPorConversacion(String conversacionId);
  Future<void> eliminarMensajesPorConversacion(String conversacionId);
  Future<String> crearNuevaConversacion();
  Future<void> guardarMensaje(MensajeChatModel mensaje);
}

class ConversacionRemoteDataSourceImpl implements ConversacionRemoteDataSource {
  final DioClient dioClient;

  ConversacionRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<MensajeChatModel>> obtenerTodosMensajes() async {
    try {
      // TODO: Integrar con API del microservicio SOCIAL
      // Por ahora retornamos lista vacía
      return [];
    } catch (e) {
      throw Exception('Error al obtener mensajes: $e');
    }
  }

  @override
  Future<List<MensajeChatModel>> obtenerMensajesPorConversacion(String conversacionId) async {
    try {
      // TODO: Integrar con API del microservicio SOCIAL
      // Endpoint: GET /api/v1/chat/conversations/{conversacionId}/messages
      final response = await dioClient.dio.get('/chat/conversations/$conversacionId/messages');
      
      final List<dynamic> messagesJson = response.data['messages'] ?? [];
      return messagesJson.map((json) => MensajeChatModel.fromApiJson(json)).toList();
    } catch (e) {
      // Fallback: retornar lista vacía
      return [];
    }
  }

  @override
  Future<void> eliminarMensajesPorConversacion(String conversacionId) async {
    try {
      // TODO: Integrar con API del microservicio SOCIAL
      // Endpoint: DELETE /api/v1/chat/conversations/{conversacionId}
      await dioClient.dio.delete('/chat/conversations/$conversacionId');
    } catch (e) {
      throw Exception('Error al eliminar conversación: $e');
    }
  }

  @override
  Future<String> crearNuevaConversacion() async {
    try {
      // TODO: Integrar con API del microservicio SOCIAL
      // Endpoint: POST /api/v1/chat/conversations
      final response = await dioClient.dio.post('/chat/conversations', data: {
        'title': 'Nueva conversación con AURA',
        'type': 'ai_chat',
      });
      
      return response.data['id'] ?? 'conv_${DateTime.now().millisecondsSinceEpoch}';
    } catch (e) {
      // Fallback: generar ID local
      return 'conv_${DateTime.now().millisecondsSinceEpoch}';
    }
  }

  @override
  Future<void> guardarMensaje(MensajeChatModel mensaje) async {
    try {
      // TODO: Integrar con API del microservicio SOCIAL
      // Endpoint: POST /api/v1/chat/conversations/{conversacionId}/messages
      await dioClient.dio.post(
        '/chat/conversations/${mensaje.conversacionId}/messages',
        data: mensaje.toApiJson(),
      );
    } catch (e) {
      throw Exception('Error al guardar mensaje: $e');
    }
  }
}
