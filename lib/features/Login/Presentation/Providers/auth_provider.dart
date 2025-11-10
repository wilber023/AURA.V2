// lib/features/Login/Presentation/Providers/auth_provider.dart

import 'package:flutter/foundation.dart';
import '../../Domain/Entities/user_entity.dart';
import '../../Domain/UseCases/login_usecase.dart';
import '../../Domain/UseCases/register_usecase.dart';
import '../../Domain/UseCases/logout_usecase.dart';
import '../../Domain/UseCases/get_current_user_usecase.dart';
import '../../Domain/UseCases/recover_password_usecase.dart';
import '../../../../Core/Network/api_service.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogoutUseCase logoutUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;
  final RecoverPasswordUseCase recoverPasswordUseCase;
  final ApiService _apiService;

  AuthProvider({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
    required this.getCurrentUserUseCase,
    required this.recoverPasswordUseCase,
  }) : _apiService = ApiService();

  AuthStatus _status = AuthStatus.initial;
  UserEntity? _currentUser;
  String? _errorMessage;

  AuthStatus get status => _status;
  UserEntity? get currentUser => _currentUser;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _status == AuthStatus.authenticated;
  
  // Getters adicionales para información del token
  bool get hasValidToken => _apiService.hasValidToken;
  Map<String, dynamic>? get tokenInfo => _apiService.tokenInfo;
  Map<String, dynamic> get authStatus => _apiService.getAuthStatus();

  Future<bool> login(String username, String password) async {
    _setStatus(AuthStatus.loading);
    
    try {
      final user = await loginUseCase(username: username, password: password);
      
      if (user != null) {
        _currentUser = user;
        _errorMessage = null;
        
        // Configurar tokens en ApiService si están disponibles
        if (user.accessToken != null) {
          _apiService.setTokens(user.accessToken, refreshToken: user.refreshToken);
        }
        
        _setStatus(AuthStatus.authenticated);
        return true;
      } else {
        _errorMessage = 'Usuario o contraseña incorrectos';
        _setStatus(AuthStatus.error);
        return false;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _setStatus(AuthStatus.error);
      return false;
    }
  }

  Future<bool> register(String username, String email, String password) async {
    _setStatus(AuthStatus.loading);
    
    try {
      final user = await registerUseCase(
        username: username,
        email: email,
        password: password,
      );
      
      if (user != null) {
        _currentUser = user;
        _errorMessage = null;
        
        // Configurar tokens en ApiService si están disponibles
        if (user.accessToken != null) {
          _apiService.setTokens(user.accessToken, refreshToken: user.refreshToken);
        }
        
        _setStatus(AuthStatus.authenticated);
        return true;
      } else {
        _errorMessage = 'Error al registrar usuario';
        _setStatus(AuthStatus.error);
        return false;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _setStatus(AuthStatus.error);
      return false;
    }
  }

  Future<void> logout() async {
    _setStatus(AuthStatus.loading);
    
    // Limpiar tokens
    _apiService.clearTokens();
    
    await logoutUseCase();
    _currentUser = null;
    _errorMessage = null;
    _setStatus(AuthStatus.unauthenticated);
  }

  Future<void> checkAuthStatus() async {
    final user = await getCurrentUserUseCase();
    
    if (user != null) {
      _currentUser = user;
      
      // Restaurar tokens si están disponibles
      if (user.accessToken != null) {
        _apiService.setTokens(user.accessToken, refreshToken: user.refreshToken);
      }
      
      _setStatus(AuthStatus.authenticated);
    } else {
      _setStatus(AuthStatus.unauthenticated);
    }
  }

  Future<bool> recoverPassword(String email) async {
    _setStatus(AuthStatus.loading);
    
    try {
      final success = await recoverPasswordUseCase(email: email);
      
      if (success) {
        _errorMessage = null;
        _setStatus(AuthStatus.unauthenticated);
        return true;
      } else {
        _errorMessage = 'Error al recuperar contraseña';
        _setStatus(AuthStatus.error);
        return false;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _setStatus(AuthStatus.error);
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Configurar el entorno de la API (dev, staging, prod)
  void setApiEnvironment(String environment) {
    _apiService.setEnvironment(environment);
    notifyListeners();
  }

  /// Verificar conexión con la API
  Future<bool> checkApiConnection() async {
    return await _apiService.checkConnection();
  }

  void _setStatus(AuthStatus status) {
    _status = status;
    notifyListeners();
  }
}
