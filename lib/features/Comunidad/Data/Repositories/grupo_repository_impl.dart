import 'package:aura_movil/features/Comunidad/Data/DataSources/grupo_local_datasource.dart';
import 'package:aura_movil/features/Comunidad/Domain/Entities/grupo_entity.dart';
import 'package:aura_movil/features/Comunidad/Domain/Repositories/grupo_repository.dart';

class GrupoRepositoryImpl implements GrupoRepository {
  final GrupoLocalDataSource dataSource;

  GrupoRepositoryImpl(this.dataSource);

  @override
  List<GrupoEntity> getMisGrupos() {
    return dataSource.getMisGrupos().map((model) => model.toEntity()).toList();
  }

  @override
  List<GrupoEntity> getGruposSugeridos() {
    return dataSource.getGruposSugeridos().map((model) => model.toEntity()).toList();
  }
}
