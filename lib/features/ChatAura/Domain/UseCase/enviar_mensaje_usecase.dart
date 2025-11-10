// lib/features/chat/domain/usecases/enviar_mensaje_usecase.dart

import '../Entities/mensaje_entity.dart';
import '../Repositories/chat_repository.dart';

class EnviarMensajeUseCase {
  final ChatRepository repository;

  EnviarMensajeUseCase(this.repository);

  Future<MensajeEntity> call(String contenido, String conversacionId) async {
    // Guardar mensaje del usuario
    final mensajeUsuario = MensajeEntity(
      id: '${conversacionId}_user_${DateTime.now().millisecondsSinceEpoch}',
      contenido: contenido,
      esUsuario: true,
      timestamp: DateTime.now(),
    );
    
    await repository.guardarMensaje(mensajeUsuario, conversacionId);

    // Generar y guardar respuesta de IA
    final mensajeIA = await repository.generarRespuestaIA(contenido, conversacionId);
    await repository.guardarMensaje(mensajeIA, conversacionId);

    return mensajeIA;
  }
}
