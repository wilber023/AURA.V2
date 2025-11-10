// lib/features/chat/domain/usecases/obtener_mensajes_usecase.dart

import '../Entities/mensaje_entity.dart';
import '../Repositories/chat_repository.dart';

class ObtenerMensajesUseCase {
  final ChatRepository repository;

  ObtenerMensajesUseCase(this.repository);

  Future<List<MensajeEntity>> call(String conversacionId) async {
    return await repository.obtenerMensajes(conversacionId);
  }
}
