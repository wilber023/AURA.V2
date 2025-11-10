// lib/features/Registro/Presentation/Providers/registro_provider.dart
import 'package:aura_movil/features/Registro/Domain/UseCase/completar_registro_usecase.dart';
import 'package:aura_movil/features/Registro/Domain/UseCase/obtener_intereses_usecase.dart';
import 'package:aura_movil/features/Registro/Domain/UseCase/registrar_usuario_usecase.dart';
import 'package:aura_movil/features/Registro/Domain/UseCase/validar_username_usecase.dart';
import 'package:flutter/material.dart';
import '../../Domain/Entities/registro_entity.dart';
import '../../Domain/Entities/interes_entity.dart';
enum RegistroStatus { initial, loading, success, error }

class RegistroProvider extends ChangeNotifier {
  final RegistrarUsuarioUseCase registrarUsuarioUseCase;
  final CompletarRegistroUseCase completarRegistroUseCase;
  final ObtenerInteresesUseCase obtenerInteresesUseCase;
  final ValidarUsernameUseCase validarUsernameUseCase;
  final ValidarUsernameUseCase validarEmailUseCase;

  RegistroProvider({
    required this.registrarUsuarioUseCase,
    required this.completarRegistroUseCase,
    required this.obtenerInteresesUseCase,
    required this.validarUsernameUseCase,
    required this.validarEmailUseCase,
  });

  RegistroStatus _status = RegistroStatus.initial;
  RegistroEntity? _registroTemporal;
  List<InteresEntity> _interesesDisponibles = [];
  Set<String> _interesesSeleccionados = {};
  String? _errorMessage;
  String _passwordStrength = '';

  RegistroStatus get status => _status;
  RegistroEntity? get registroTemporal => _registroTemporal;
  List<InteresEntity> get interesesDisponibles => _interesesDisponibles;
  Set<String> get interesesSeleccionados => _interesesSeleccionados;
  String? get errorMessage => _errorMessage;
  String get passwordStrength => _passwordStrength;

  Future<bool> registrarPaso1({
    required String username,
    required String password,
    required String email,
  }) async {
    _setStatus(RegistroStatus.loading);

    try {
      final exito = await registrarUsuarioUseCase(
        username: username,
        password: password,
        email: email,
      );

      if (exito) {
        _registroTemporal = RegistroEntity(
          username: username,
          password: password,
          email: email,
        );
        _errorMessage = null;
        _setStatus(RegistroStatus.success);
        return true;
      } else {
        _errorMessage = 'Error al registrar usuario';
        _setStatus(RegistroStatus.error);
        return false;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _setStatus(RegistroStatus.error);
      return false;
    }
  }

  Future<bool> completarRegistro() async {
    if (_registroTemporal == null) {
      _errorMessage = 'No hay registro temporal';
      return false;
    }

    _setStatus(RegistroStatus.loading);

    try {
      final exito = await completarRegistroUseCase(
        username: _registroTemporal!.username,
        intereses: _interesesSeleccionados.toList(),
      );

      if (exito) {
        _errorMessage = null;
        _setStatus(RegistroStatus.success);
        return true;
      } else {
        _errorMessage = 'Error al completar registro';
        _setStatus(RegistroStatus.error);
        return false;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _setStatus(RegistroStatus.error);
      return false;
    }
  }

  Future<void> cargarIntereses() async {
    try {
      _interesesDisponibles = await obtenerInteresesUseCase();
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al cargar intereses';
    }
  }

  void toggleInteres(String interes) {
    if (_interesesSeleccionados.contains(interes)) {
      _interesesSeleccionados.remove(interes);
    } else {
      _interesesSeleccionados.add(interes);
    }
    notifyListeners();
  }

  void evaluarPasswordStrength(String password) {
    if (password.isEmpty) {
      _passwordStrength = '';
    } else if (password.length < 6) {
      _passwordStrength = 'Débil';
    } else if (password.length < 8) {
      _passwordStrength = 'Media';
    } else {
      _passwordStrength = 'Fuerte';
    }
    notifyListeners();
  }

  Color getPasswordStrengthColor() {
    switch (_passwordStrength) {
      case 'Débil':
        return const Color(0xFFF44336);
      case 'Media':
        return const Color(0xFFFF9800);
      case 'Fuerte':
        return const Color(0xFF4CAF50);
      default:
        return const Color(0xFF9E9E9E);
    }
  }

  Future<bool> validarUsername(String username) async {
    try {
      return await validarUsernameUseCase(username);
    } catch (e) {
      return false;
    }
  }

  Future<bool> validarEmail(String email) async {
    try {
      return await validarEmailUseCase(email);
    } catch (e) {
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void reset() {
    _registroTemporal = null;
    _interesesSeleccionados.clear();
    _errorMessage = null;
    _passwordStrength = '';
    _setStatus(RegistroStatus.initial);
  }

  void _setStatus(RegistroStatus status) {
    _status = status;
    notifyListeners();
  }
}
