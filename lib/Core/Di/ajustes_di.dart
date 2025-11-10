// lib/Core/Di/ajustes_di.dart - Provider temporal para evitar errores

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Provider temporal simplificado
class AjustesProvider extends ChangeNotifier {
  bool _notificacionesActivas = true;
  bool _modoOscuro = false;
  String _idioma = 'es';
  String _mensaje = 'Ajustes funcionando en modo local. Algunos cambios no se sincronizarán sin API.';
  
  bool get notificacionesActivas => _notificacionesActivas;
  bool get modoOscuro => _modoOscuro;
  String get idioma => _idioma;
  String get mensaje => _mensaje;
  bool get hayConexion => false;
  
  void toggleNotificaciones() {
    _notificacionesActivas = !_notificacionesActivas;
    _mensaje = 'Notificaciones ${_notificacionesActivas ? "activadas" : "desactivadas"} (solo local)';
    notifyListeners();
  }
  
  void toggleModoOscuro() {
    _modoOscuro = !_modoOscuro;
    _mensaje = 'Modo ${_modoOscuro ? "oscuro" : "claro"} activado (solo local)';
    notifyListeners();
  }
  
  void cambiarIdioma(String nuevoIdioma) {
    _idioma = nuevoIdioma;
    _mensaje = 'Idioma cambiado a $nuevoIdioma (solo local)';
    notifyListeners();
  }
}

List<ChangeNotifierProvider> get ajustesProviders => [
  ChangeNotifierProvider(create: (_) => AjustesProvider()),
];
