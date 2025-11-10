// lib/features/conversacion_aura/domain/usecases/obtener_conversaciones.dart

import '../Entities/mensaje_chat.dart';
import '../Repositories/conversacion_repository.dart';

class ObtenerConversaciones {
  final ConversacionRepository repository;

  ObtenerConversaciones(this.repository);

  Future<Map<String, List<MensajeChat>>> call() async {
    final conversaciones = await repository.obtenerTodasConversaciones();
    
    // Ordenar por fecha más reciente
    final conversacionesOrdenadas = Map.fromEntries(
      conversaciones.entries.toList()
        ..sort((a, b) => b.value.last.timestamp.compareTo(a.value.last.timestamp))
    );
    
    return conversacionesOrdenadas;
  }
}
