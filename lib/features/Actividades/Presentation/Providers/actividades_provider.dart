 
import 'package:aura_movil/features/Actividades/Domain/UseCase/get_actividades_por_categoria_usecase.dart';
import 'package:flutter/material.dart';
import '../../Domain/Entities/actividad_entity.dart'; 
class ActividadesProvider extends ChangeNotifier {
  final GetActividadesPorCategoriaUseCase getActividadesPorCategoriaUseCase;

  ActividadesProvider({
    required this.getActividadesPorCategoriaUseCase,
  });

  List<ActividadEntity> _actividades = [];
  String _categoriaSeleccionada = 'Todos';
  bool _isLoading = false;
  String? _error;

  List<ActividadEntity> get actividades => _actividades;
  String get categoriaSeleccionada => _categoriaSeleccionada;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final List<String> categorias = ['Todos', 'Deporte', 'Arte', 'Social'];

  Future<void> loadActividades() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _actividades = await getActividadesPorCategoriaUseCase(_categoriaSeleccionada);
    } catch (e) {
      _error = 'Error al cargar actividades: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void cambiarCategoria(String categoria) {
    _categoriaSeleccionada = categoria;
    loadActividades();
  }
}
