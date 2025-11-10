import 'package:aura_movil/features/Comunidad/Domain/Entities/grupo_entity.dart';
import 'package:aura_movil/features/Comunidad/Domain/Repositories/grupo_repository.dart';

class GetMisGruposUseCase {
  final GrupoRepository repository;

  GetMisGruposUseCase(this.repository);

  List<GrupoEntity> call() {
    return repository.getMisGrupos();
  }
}
