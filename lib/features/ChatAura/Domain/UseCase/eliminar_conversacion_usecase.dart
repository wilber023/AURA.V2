// lib/features/chat/domain/usecases/eliminar_conversacion_usecase.dart

import '../repositories/chat_repository.dart';

class EliminarConversacionUseCase {
  final ChatRepository repository;

  EliminarConversacionUseCase(this.repository);

  Future<void> call(String conversacionId) async {
    await repository.eliminarConversacion(conversacionId);
  }
}
