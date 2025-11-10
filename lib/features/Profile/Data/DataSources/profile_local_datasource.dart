// lib/features/Profile/Data/DataSources/profile_local_datasource.dart

import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../Models/usuario_model.dart';

abstract class ProfileLocalDatasource {
  Future<UsuarioModel?> obtenerUsuario();
  Future<void> guardarUsuario(UsuarioModel usuario);
  Future<void> eliminarUsuario();
}

class ProfileLocalDatasourceImpl implements ProfileLocalDatasource {
  static const String _usuarioKey = 'cached_user_profile';

  @override
  Future<UsuarioModel?> obtenerUsuario() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userData = prefs.getString(_usuarioKey);
      
      if (userData != null) {
        final json = jsonDecode(userData);
        return UsuarioModel.fromJson(json);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> guardarUsuario(UsuarioModel usuario) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userData = jsonEncode(usuario.toJson());
      await prefs.setString(_usuarioKey, userData);
    } catch (e) {
      // Manejo de error silencioso
    }
  }

  @override
  Future<void> eliminarUsuario() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_usuarioKey);
    } catch (e) {
      // Manejo de error silencioso
    }
  }
}
