import 'package:aura_movil/features/Comunidad/Domain/Entities/grupo_entity.dart';
import 'package:aura_movil/features/Comunidad/Domain/Usecase/get_grupos_sugeridos_usecase.dart';
import 'package:aura_movil/features/Comunidad/Domain/Usecase/get_mis_grupos_usecase.dart';
import 'package:flutter/foundation.dart';

class ComunidadProvider extends ChangeNotifier {
  final GetMisGruposUseCase getMisGruposUseCase;
  final GetGruposSugeridosUseCase getGruposSugeridosUseCase;

  List<GrupoEntity> _misGrupos = [];
  List<GrupoEntity> _gruposSugeridos = [];
  bool _isLoading = false;

  List<GrupoEntity> get misGrupos => _misGrupos;
  List<GrupoEntity> get gruposSugeridos => _gruposSugeridos;
  bool get isLoading => _isLoading;

  ComunidadProvider({
    required this.getMisGruposUseCase,
    required this.getGruposSugeridosUseCase,
  });

  void loadData() {
    _isLoading = true;
    notifyListeners();

    _misGrupos = getMisGruposUseCase();
    _gruposSugeridos = getGruposSugeridosUseCase();

    _isLoading = false;
    notifyListeners();
  }

  void unirseAGrupo(GrupoEntity grupo) {
    // Lógica para unirse a un grupo
    // Aquí podrías agregar el grupo a misGrupos
    notifyListeners();
  }
}
