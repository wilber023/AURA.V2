

import 'package:aura_movil/Core/Di/pouts_injection.dart';
import 'package:aura_movil/features/Login/Presentation/Providers/auth_provider.dart';
 
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:device_preview/device_preview.dart';

import 'Core/Di/injection_container.dart' as login_di;
import 'Core/Di/registro_injection.dart' as registro_di;

import 'Core/Di/profile_di.dart';      
import 'Core/Di/diario_di.dart';  
import 'Core/Di/feed_di.dart';
import 'Core/Di/actividades_di.dart';
import 'Core/Di/comunidad_di.dart';
import 'Core/Di/ajustes_di.dart';
import 'Core/Di/recuperar_password_di.dart';         
import 'Core/Router/simple_router.dart';

import 'features/Registro/Presentation/Providers/registro_provider.dart';

class AuraApp extends StatelessWidget {
  const AuraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => login_di.sl<AuthProvider>()),
        ChangeNotifierProvider(create: (_) => registro_di.sl<RegistroProvider>()),

        ...crearPoustProviders,
        ...profileProviders,
        ...diarioProviders,
        ...feedProviders,
        ...actividadesProviders,
        ...comunidadProviders,
        ...ajustesProviders,
        ...recuperarPasswordProviders,
      ],
      child: MaterialApp.router(
        routerConfig: appRouter,
        useInheritedMediaQuery: true,
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,
        title: 'AURA - Salud Mental',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: const Color(0xFF6C63FF),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF6C63FF),
            brightness: Brightness.light,
          ),
          useMaterial3: true,
        ),
      ),
    );
  }
}
