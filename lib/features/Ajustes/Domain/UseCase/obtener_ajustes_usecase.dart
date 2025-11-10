import '../Entities/ajustes_entity.dart';
import '../Repositories/ajustes_repository.dart';

class ObtenerAjustesUseCase {
  final AjustesRepository repository;

  ObtenerAjustesUseCase(this.repository);

  Future<AjustesEntity> call() async {
    return await repository.obtenerAjustes();
  }
}
