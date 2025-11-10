import 'package:flutter/material.dart';
import 'package:aura_movil/my_app.dart';
import 'Core/Di/injection_container.dart' as login_di;
import 'Core/Di/registro_injection.dart' as registro_di;
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await login_di.init();
  await registro_di.initRegistro();

  await initializeDateFormatting('es_MX', null);
  
  runApp(const AuraApp());
}

