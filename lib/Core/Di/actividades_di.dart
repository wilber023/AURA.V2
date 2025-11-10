// lib/Core/Di/actividades_di.dart - Provider temporal para evitar errores

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Provider temporal simplificado
class ActividadesProvider extends ChangeNotifier {
  List<dynamic> _actividades = [];
  List<dynamic> _categorias = [];
  bool _isLoading = false;
  String _mensaje = 'Sin conexión a la API. Conecta el servidor para ver actividades.';
  
  List<dynamic> get actividades => _actividades;
  List<dynamic> get categorias => _categorias;
  bool get isLoading => _isLoading;
  String get mensaje => _mensaje;
  bool get hayConexion => false;
  
  void cargarActividades() async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 1));
    
    _isLoading = false;
    _actividades = [];
    notifyListeners();
  }
  
  void cargarCategorias() async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 1));
    
    _isLoading = false;
    _categorias = [];
    notifyListeners();
  }
  
  void filtrarPorCategoria(String categoria) {
    _mensaje = 'Filtro no disponible sin conexión a la API';
    notifyListeners();
  }
}

List<ChangeNotifierProvider> get actividadesProviders => [
  ChangeNotifierProvider(create: (_) => ActividadesProvider()),
];
