// lib/features/RecuperarPassword/Presentation/Providers/recuperar_password_provider.dart

import 'package:flutter/material.dart';
import '../../Domain/Entities/recuperar_password_entity.dart';
import '../../Domain/UseCase/enviar_enlace_recuperacion_use_case.dart';

class RecuperarPasswordProvider extends ChangeNotifier {
  final EnviarEnlaceRecuperacionUseCase enviarEnlaceUseCase;

  RecuperarPasswordProvider({
    required this.enviarEnlaceUseCase,
  });

  bool _cargando = false;
  bool get cargando => _cargando;

  RecuperarPasswordEntity? _resultado;
  RecuperarPasswordEntity? get resultado => _resultado;

  String? _error;
  String? get error => _error;

  Future<void> enviarEnlaceRecuperacion(String email) async {
    _cargando = true;
    _error = null;
    notifyListeners();

    try {
      _resultado = await enviarEnlaceUseCase.call(email);
      _cargando = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _cargando = false;
      notifyListeners();
    }
  }

  void limpiarResultado() {
    _resultado = null;
    _error = null;
    notifyListeners();
  }
}
