// lib/features/detalle_actividad/domain/usecases/registrar_interes_usecase.dart

import '../Repositories/actividad_repository.dart';

class RegistrarInteresUseCase {
  final ActividadRepository repository;

  RegistrarInteresUseCase(this.repository);

  Future<bool> call(String actividadId, String userId) async {
    return await repository.registrarInteresEnActividad(actividadId, userId);
  }
}

class CancelarRegistroUseCase {
  final ActividadRepository repository;

  CancelarRegistroUseCase(this.repository);

  Future<bool> call(String actividadId, String userId) async {
    return await repository.cancelarRegistroActividad(actividadId, userId);
  }
}
