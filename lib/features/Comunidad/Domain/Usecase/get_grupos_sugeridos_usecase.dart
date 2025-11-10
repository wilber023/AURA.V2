import 'package:aura_movil/features/Comunidad/Domain/Entities/grupo_entity.dart';
import 'package:aura_movil/features/Comunidad/Domain/Repositories/grupo_repository.dart';

class GetGruposSugeridosUseCase {
  final GrupoRepository repository;

  GetGruposSugeridosUseCase(this.repository);

  List<GrupoEntity> call() {
    return repository.getGruposSugeridos();
  }
}
