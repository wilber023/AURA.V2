// lib/features/Registro/Data/Datasources/registro_local_datasource.dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';
import '../Models/registro_model.dart';
import '../Models/interes_model.dart';

abstract class RegistroLocalDataSource {
  Future<void> guardarRegistro(RegistroModel registro);
  Future<RegistroModel?> obtenerRegistro(String username);
  Future<void> actualizarIntereses(String username, List<String> intereses);
  Future<List<InteresModel>> obtenerInteresesLocales();
}

class RegistroLocalDataSourceImpl implements RegistroLocalDataSource {
  final FlutterSecureStorage secureStorage;

  static const String _registroPrefix = 'registro_';
  // static const String _interesesKey = 'intereses_disponibles'; // No utilizado por ahora

  RegistroLocalDataSourceImpl({FlutterSecureStorage? secureStorage})
      : secureStorage = secureStorage ?? const FlutterSecureStorage();

  @override
  Future<void> guardarRegistro(RegistroModel registro) async {
    final registroJson = json.encode(registro.toJson());
    await secureStorage.write(
      key: '$_registroPrefix${registro.username}',
      value: registroJson,
    );
  }

  @override
  Future<RegistroModel?> obtenerRegistro(String username) async {
    try {
      final registroJson = await secureStorage.read(
        key: '$_registroPrefix$username',
      );

      if (registroJson == null) return null;

      final registroMap = json.decode(registroJson) as Map<String, dynamic>;
      return RegistroModel.fromJson(registroMap);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> actualizarIntereses(String username, List<String> intereses) async {
    final registro = await obtenerRegistro(username);
    if (registro == null) return;

    final registroActualizado = RegistroModel(
      username: registro.username,
      password: registro.password,
      email: registro.email,
      intereses: intereses,
    );

    await guardarRegistro(registroActualizado);
  }

  @override
  Future<List<InteresModel>> obtenerInteresesLocales() async {
    // Retorna lista hardcodeada de intereses
    return [
      const InteresModel(nombre: 'Deportes', icono: 'sports_soccer'),
      const InteresModel(nombre: 'Arte', icono: 'palette'),
      const InteresModel(nombre: 'Música', icono: 'music_note'),
      const InteresModel(nombre: 'Lectura', icono: 'menu_book'),
      const InteresModel(nombre: 'Tecnología', icono: 'computer'),
      const InteresModel(nombre: 'Naturaleza', icono: 'nature'),
      const InteresModel(nombre: 'Voluntariado', icono: 'volunteer_activism'),
      const InteresModel(nombre: 'Gaming', icono: 'sports_esports'),
      const InteresModel(nombre: 'Fotografía', icono: 'camera_alt'),
      const InteresModel(nombre: 'Cocina', icono: 'restaurant'),
      const InteresModel(nombre: 'Baile', icono: 'emoji_people'),
      const InteresModel(nombre: 'Meditación', icono: 'self_improvement'),
    ];
  }
}
