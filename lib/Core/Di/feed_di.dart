// lib/Core/Di/feed_di.dart - Provider temporal para evitar errores

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Provider temporal simplificado
class FeedProvider extends ChangeNotifier {
  List<dynamic> _posts = [];
  List<dynamic> _historias = [];
  bool _isLoading = false;
  String _mensaje = 'Sin conexión a la API. Conecta el servidor para ver contenido.';
  
  List<dynamic> get posts => _posts;
  List<dynamic> get historias => _historias;
  bool get isLoading => _isLoading;
  String get mensaje => _mensaje;
  bool get hayConexion => false; // Siempre false para indicar que es temporal
  
  void cargarPosts() async {
    _isLoading = true;
    notifyListeners();
    
    // Simular carga
    await Future.delayed(const Duration(seconds: 1));
    
    _isLoading = false;
    _posts = []; // Lista vacía ya que no hay API
    notifyListeners();
  }
  
  void cargarHistorias() async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 1));
    
    _isLoading = false;
    _historias = [];
    notifyListeners();
  }
  
  void toggleLike(String postId) {
    // Mostrar mensaje de que no hay conexión
    _mensaje = 'No se puede dar like sin conexión a la API';
    notifyListeners();
  }
}

List<ChangeNotifierProvider> get feedProviders => [
  ChangeNotifierProvider(create: (_) => FeedProvider()),
];
