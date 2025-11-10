import 'package:aura_movil/features/Ajustes/Data/Models/ajustes_models.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert'; 

abstract class AjustesLocalDataSource {
  Future<AjustesModel> obtenerAjustes();
  Future<void> guardarAjustes(AjustesModel ajustes);
  Future<void> limpiarDatos();
}

class AjustesLocalDataSourceImpl implements AjustesLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String _ajustesKey = 'ajustes_key';

  AjustesLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<AjustesModel> obtenerAjustes() async {
    final jsonString = sharedPreferences.getString(_ajustesKey);
    if (jsonString != null) {
      return AjustesModel.fromJson(json.decode(jsonString));
    }
    // Valores por defecto
    return AjustesModel(
      autenticacionDosFact: false,
      notificacionesPush: true,
      sonidosVibraciones: true,
    );
  }

  @override
  Future<void> guardarAjustes(AjustesModel ajustes) async {
    final jsonString = json.encode(ajustes.toJson());
    await sharedPreferences.setString(_ajustesKey, jsonString);
  }

  @override
  Future<void> limpiarDatos() async {
    await sharedPreferences.clear();
  }
}
