import '../Entities/ajustes_entity.dart';
import '../Repositories/ajustes_repository.dart';

class GuardarAjustesUseCase {
  final AjustesRepository repository;

  GuardarAjustesUseCase(this.repository);

  Future<void> call(AjustesEntity ajustes) async {
    await repository.guardarAjustes(ajustes);
  }
}
