import 'package:aura_movil/features/Comunidad/Domain/Entities/grupo_entity.dart';

abstract class GrupoRepository {
  List<GrupoEntity> getMisGrupos();
  List<GrupoEntity> getGruposSugeridos();
}
