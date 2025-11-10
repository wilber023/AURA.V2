// lib/features/actividades/domain/usecases/get_actividades_usecase.dart

import '../Entities/actividad_entity.dart';
import '../Repositories/actividad_repository.dart';

class GetActividadesUseCase {
  final ActividadRepository repository;

  GetActividadesUseCase(this.repository);

  Future<List<ActividadEntity>> call() async {
    return await repository.getActividades();
  }
}
