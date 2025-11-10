// lib/features/RecuperarPassword/Data/DataSources/recuperar_password_datasource.dart

import '../Models/recuperar_password_model.dart';

abstract class RecuperarPasswordDataSource {
  Future<RecuperarPasswordModel> enviarEnlaceRecuperacion(String email);
}
