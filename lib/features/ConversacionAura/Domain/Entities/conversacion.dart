// lib/features/conversacion_aura/domain/entities/conversacion.dart

import 'mensaje_chat.dart';

class Conversacion {
  final String id;
  final List<MensajeChat> mensajes;
  final DateTime ultimaActualizacion;

  Conversacion({
    required this.id,
    required this.mensajes,
    required this.ultimaActualizacion,
  });

  String get previsualizacion {
    for (var i = mensajes.length - 1; i >= 0; i--) {
      if (mensajes[i].contenido.isNotEmpty) {
        return mensajes[i].contenido;
      }
    }
    return '';
  }

  int get cantidadMensajes => mensajes.length;
}
