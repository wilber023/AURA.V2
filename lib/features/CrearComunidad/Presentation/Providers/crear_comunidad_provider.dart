import 'dart:io';
import 'package:flutter/material.dart';
import '../../domain/entities/comunidad.dart';
import '../../domain/usecase/crear_comunidad_usecase.dart';

enum CrearComunidadState {
  initial,
  loading,
  success,
  error,
}

class CrearComunidadProvider extends ChangeNotifier {
  final CrearComunidadUseCase crearComunidadUseCase;

  CrearComunidadProvider(this.crearComunidadUseCase);

  CrearComunidadState _state = CrearComunidadState.initial;
  String? _errorMessage;
  Comunidad? _comunidadCreada;

  CrearComunidadState get state => _state;
  String? get errorMessage => _errorMessage;
  Comunidad? get comunidadCreada => _comunidadCreada;

  bool get isLoading => _state == CrearComunidadState.loading;

  Future<void> crearComunidad({
    required String nombre,
    required String descripcion,
    required File imagen,
    required String categoria,
    required List<String> tags,
    required bool esPublica,
  }) async {
    _state = CrearComunidadState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final comunidad = await crearComunidadUseCase(
        nombre: nombre,
        descripcion: descripcion,
        imagen: imagen,
        categoria: categoria,
        tags: tags,
        esPublica: esPublica,
      );

      _comunidadCreada = comunidad;
      _state = CrearComunidadState.success;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _state = CrearComunidadState.error;
      notifyListeners();
    }
  }

  void reset() {
    _state = CrearComunidadState.initial;
    _errorMessage = null;
    _comunidadCreada = null;
    notifyListeners();
  }
}
