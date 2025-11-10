import 'package:aura_movil/features/Ajustes/Presentation/Pages/ajustes_page.dart';
import 'package:aura_movil/features/Diario/Presentation/Pages/diario_page.dart';
import 'package:aura_movil/features/Profile/Domain/UseCase/get_usuario_usecase.dart';
import 'package:flutter/material.dart'; 
import '../../Domain/Entities/usuario.dart';

class ProfileProvider extends ChangeNotifier {
  final GetUsuarioUseCase _getUsuarioUseCase;

  ProfileProvider(this._getUsuarioUseCase);
 
  Usuario? _usuario;
  bool _cargando = true;
  TabController? _tabController;

  // Datos simulados (movidos desde la page)
  final int _posts = 12;
  final int _seguidores = 48;
  final int _siguiendo = 35;

  // --- Getters ---
  Usuario? get usuario => _usuario;
  bool get cargando => _cargando;
  TabController? get tabController => _tabController;
  int get posts => _posts;
  int get seguidores => _seguidores;
  int get siguiendo => _siguiendo;
 
  void initTabController(TickerProvider vsync) {
    _tabController = TabController(length: 3, vsync: vsync);
  } 
  Future<void> cargarDatos() async {
    _cargando = true;
    notifyListeners();  

  
    _usuario = await _getUsuarioUseCase.execute();  

    _cargando = false;
    notifyListeners();  
  }
 
  void irAjustes(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AjustesPage()),
    );
  }

  void irADiario(BuildContext context) { 
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DiarioPage()),
    );
  }

  void irAEditarPerfil(BuildContext context) { 
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }
}
