import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  int _selectedIndex = 0;
  bool _mostrarChatIA = false;

  int get selectedIndex => _selectedIndex;
  bool get mostrarChatIA => _mostrarChatIA;

  void cambiarPagina(int index) {
    _selectedIndex = index;
    if (index != 0) {
      _mostrarChatIA = false;
    }
    notifyListeners();
  }

  void toggleChatIA() {
    _mostrarChatIA = !_mostrarChatIA;
    notifyListeners();
  }

  void cerrarChatIA() {
    _mostrarChatIA = false;
    notifyListeners();
  }
}
