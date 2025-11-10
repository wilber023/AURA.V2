import 'package:flutter/material.dart';
import '../../Domain/Entities/ajustes_entity.dart';
import '../../Domain/UseCase/obtener_ajustes_usecase.dart';
import '../../Domain/UseCase/guardar_ajustes_usecase.dart';
import '../../Domain/UseCase/cerrar_sesion_usecase.dart';

class AjustesProvider extends ChangeNotifier {
  final ObtenerAjustesUseCase obtenerAjustesUseCase;
  final GuardarAjustesUseCase guardarAjustesUseCase;
  final CerrarSesionUseCase cerrarSesionUseCase;

  AjustesProvider({
    required this.obtenerAjustesUseCase,
    required this.guardarAjustesUseCase,
    required this.cerrarSesionUseCase,
  });

  AjustesEntity _ajustes = AjustesEntity(
    autenticacionDosFact: false,
    notificacionesPush: true,
    sonidosVibraciones: true,
  );

  bool _isLoading = false;
  String? _errorMessage;

  AjustesEntity get ajustes => _ajustes;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> cargarAjustes() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _ajustes = await obtenerAjustesUseCase();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> actualizarAutenticacionDosFact(bool valor) async {
    _ajustes = _ajustes.copyWith(autenticacionDosFact: valor);
    notifyListeners();
    await _guardarAjustes();
  }

  Future<void> actualizarNotificacionesPush(bool valor) async {
    _ajustes = _ajustes.copyWith(notificacionesPush: valor);
    notifyListeners();
    await _guardarAjustes();
  }

  Future<void> actualizarSonidosVibraciones(bool valor) async {
    _ajustes = _ajustes.copyWith(sonidosVibraciones: valor);
    notifyListeners();
    await _guardarAjustes();
  }

  Future<void> _guardarAjustes() async {
    try {
      await guardarAjustesUseCase(_ajustes);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<bool> cerrarSesion() async {
    try {
      await cerrarSesionUseCase();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
}
