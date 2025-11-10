// lib/features/RecuperarPassword/Data/DataSources/recuperar_password_datasource_impl.dart

import '../Models/recuperar_password_model.dart';
import 'recuperar_password_datasource.dart';

class RecuperarPasswordDataSourceImpl implements RecuperarPasswordDataSource {
  @override
  Future<RecuperarPasswordModel> enviarEnlaceRecuperacion(String email) async {
    // Simulación de llamada a API
    await Future.delayed(const Duration(seconds: 2));
    
    // Aquí deberías hacer la llamada real a tu API
    // Por ahora simularemos una respuesta
    // Ejemplo: final response = await http.post(...);
    
    // Simulamos que algunos emails existen
    final emailsValidos = [
      'usuario1@example.com',
      'usuario2@example.com',
      'test@test.com',
    ];
    
    final existe = emailsValidos.contains(email.toLowerCase());
    
    return RecuperarPasswordModel(
      email: email,
      username: existe ? email.split('@')[0] : null,
      success: existe,
    );
  }
}
