// lib/features/actividades/domain/usecases/get_actividades_por_categoria_usecase.dart

import '../Entities/actividad_entity.dart';
import '../Repositories/actividad_repository.dart';

class GetActividadesPorCategoriaUseCase {
  final ActividadRepository repository;

  GetActividadesPorCategoriaUseCase(this.repository);

  Future<List<ActividadEntity>> call(String categoria) async {
    if (categoria == 'Todos') {
      return await repository.getActividades();
    }
    return await repository.getActividadesPorCategoria(categoria);
  }
}
