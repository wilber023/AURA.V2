// lib/features/conversacion_aura/domain/usecases/eliminar_conversacion.dart

import '../repositories/conversacion_repository.dart';

class EliminarConversacion {
  final ConversacionRepository repository;

  EliminarConversacion(this.repository);

  Future<void> call(String conversacionId) async {
    await repository.eliminarConversacion(conversacionId);
  }
}
