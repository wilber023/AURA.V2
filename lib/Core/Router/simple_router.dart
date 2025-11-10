import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'routes.dart';
import '../../features/Starting/splash_page.dart';
import '../../features/Starting/welcome_page.dart';
import '../../features/Login/Presentation/Pages/login_page.dart';
import '../../features/Feed/Presentation/Pages/feed_page.dart';
import '../../features/CrearPoust/Presentation/Pages/crear_poust_page.dart';
import '../../features/Profile/Presentation/Pages/profile_page.dart';
import '../../features/Registro/Presentation/Pages/registro_page.dart';
import '../../features/Home/Presentation/Pages/home_page.dart';
import '../../features/DetalleActividad/Presentation/Pages/detalle_actividad_page.dart';
import '../../features/DetalleActividad/Domain/Entities/actividad_entity.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splashPath,
  debugLogDiagnostics: true,
  routes: [
    // === RUTAS DE AUTENTICACIÓN ===
    GoRoute(
      path: AppRoutes.splashPath,
      name: AppRoutes.splash,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: '/welcome',
      name: 'welcome',
      builder: (context, state) => const WelcomePage(),
    ),
    GoRoute(
      path: AppRoutes.loginPath,
      name: AppRoutes.login,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: AppRoutes.registerPath,
      name: AppRoutes.register,
      builder: (context, state) => const RegistroPage(),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/feed',
      name: 'feed',
      builder: (context, state) => const FeedPage(),
    ),
    GoRoute(
      path: '/create-post',
      name: 'createPost',
      builder: (context, state) => const CrearPoustPage(),
    ),
    GoRoute(
      path: '/profile',
      name: 'profile',
      builder: (context, state) => const ProfilePage(),
    ),
    GoRoute(
      path: '/activity-detail/:activityId',
      name: 'activityDetail',
      builder: (context, state) {
        final activityId = state.pathParameters['activityId']!;
        // Crear una actividad dummy para DetalleActividad
        // TODO: Implementar carga de datos reales desde API
        final actividadDetalle = ActividadEntity(
          id: activityId,
          titulo: 'Cargando...',
          organizacion: '',
          imagen: '',
          rating: 0.0,
          resenas: 0,
          descripcion: 'Cargando detalles...',
          direccion: '',
          horarios: '',
          costo: '',
          rangoEdad: '',
          listaResenas: [],
        );
        return DetalleActividadPage(actividad: actividadDetalle);
      },
    ),
  ],
  
  // Manejo de errores
  errorBuilder: (context, state) => const Scaffold(
    body: Center(
      child: Text('Página no encontrada'),
    ),
  ),
);
