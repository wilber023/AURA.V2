// lib/features/chat/presentation/providers/chat_provider.dart

import 'package:aura_movil/features/ChatAura/Domain/UseCase/eliminar_conversacion_usecase.dart';
import 'package:aura_movil/features/ChatAura/Domain/UseCase/enviar_mensaje_usecase.dart';
import 'package:aura_movil/features/ChatAura/Domain/UseCase/obtener_mensajes_usecase.dart';
import 'package:aura_movil/features/ChatAura/Domain/Entities/mensaje_entity.dart';
import 'package:flutter/material.dart'; 
class ChatProvider extends ChangeNotifier {
  final ObtenerMensajesUseCase obtenerMensajesUseCase;
  final EnviarMensajeUseCase enviarMensajeUseCase;
  final EliminarConversacionUseCase eliminarConversacionUseCase;

  ChatProvider({
    required this.obtenerMensajesUseCase,
    required this.enviarMensajeUseCase,
    required this.eliminarConversacionUseCase,
  });

  List<MensajeEntity> _mensajes = [];
  bool _cargando = false;
  String _conversacionActualId = 'conversacion_principal';

  List<MensajeEntity> get mensajes => _mensajes;
  bool get cargando => _cargando;
  String get conversacionActualId => _conversacionActualId;

  Future<void> cargarMensajes() async {
    _cargando = true;
    notifyListeners();

    // Simulamos que no hay conexión a la API
    await Future.delayed(const Duration(seconds: 1));

    // Mensaje informativo sobre la falta de API
    _mensajes = [
      MensajeEntity(
        id: '${_conversacionActualId}_api_error',
        contenido: '🤖 Hola, soy Aura, tu coach de salud mental.\n\n⚠️ Actualmente no tengo conexión con el servidor de IA.\n\nPara chatear conmigo, necesitas:\n• Conectar el backend de la aplicación\n• Configurar la API de OpenAI o similar\n\nMientras tanto, puedes explorar las otras funciones de la app.',
        esUsuario: false,
        timestamp: DateTime.now(),
      )
    ];

    _cargando = false;
    notifyListeners();
  }

  Future<void> enviarMensaje(String contenido) async {
    if (contenido.trim().isEmpty) return;

    // Agregar el mensaje del usuario
    _mensajes.add(MensajeEntity(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      contenido: contenido,
      esUsuario: true,
      timestamp: DateTime.now(),
    ));
    notifyListeners();

    // Simular respuesta indicando falta de API
    await Future.delayed(const Duration(seconds: 1));
    
    _mensajes.add(MensajeEntity(
      id: 'aura_${DateTime.now().millisecondsSinceEpoch}',
      contenido: 'Lo siento, no puedo responder en este momento porque el servidor de IA no está conectado. 😔\n\nPor favor, conecta el backend para poder ayudarte.',
      esUsuario: false,
      timestamp: DateTime.now(),
    ));
    notifyListeners();
  }

  Future<void> nuevaConversacion() async {
    _conversacionActualId = 'conversacion_${DateTime.now().millisecondsSinceEpoch}';
    _mensajes.clear();
    await cargarMensajes();
  }

  void cambiarConversacion(String conversacionId) {
    _conversacionActualId = conversacionId;
    cargarMensajes();
  }

  Future<void> eliminarConversacion(String conversacionId) async {
    await eliminarConversacionUseCase(conversacionId);
    
    if (conversacionId == _conversacionActualId) {
      _conversacionActualId = 'conversacion_principal';
      await cargarMensajes();
    }
  }
}
