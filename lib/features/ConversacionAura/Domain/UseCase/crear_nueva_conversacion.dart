// lib/features/conversacion_aura/domain/usecases/crear_nueva_conversacion.dart

import '../repositories/conversacion_repository.dart';

class CrearNuevaConversacion {
  final ConversacionRepository repository;

  CrearNuevaConversacion(this.repository);

  Future<String> call() async {
    return await repository.crearNuevaConversacion();
  }
}
