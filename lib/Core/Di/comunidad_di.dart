// lib/Core/Di/comunidad_di.dart - Provider temporal para evitar errores

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Provider temporal simplificado
class ComunidadProvider extends ChangeNotifier {
  List<dynamic> _publicaciones = [];
  List<dynamic> _grupos = [];
  bool _isLoading = false;
  String _mensaje = 'Sin conexión a la API. Conecta el servidor para ver la comunidad.';
  
  List<dynamic> get publicaciones => _publicaciones;
  List<dynamic> get grupos => _grupos;
  bool get isLoading => _isLoading;
  String get mensaje => _mensaje;
  bool get hayConexion => false;
  
  void cargarPublicaciones() async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 1));
    
    _isLoading = false;
    _publicaciones = [];
    notifyListeners();
  }
  
  void cargarGrupos() async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 1));
    
    _isLoading = false;
    _grupos = [];
    notifyListeners();
  }
  
  void crearPublicacion(String contenido) {
    _mensaje = 'No se puede crear publicación sin conexión a la API';
    notifyListeners();
  }
}

List<ChangeNotifierProvider> get comunidadProviders => [
  ChangeNotifierProvider(create: (_) => ComunidadProvider()),
];
