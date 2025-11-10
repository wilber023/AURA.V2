// lib/di/di_conversacion.dart

import 'package:aura_movil/features/ConversacionAura/Data/DataSources/conversacion_remote_datasource.dart';
import 'package:aura_movil/features/ConversacionAura/Data/Repositories/conversacion_repository_impl.dart';
import 'package:aura_movil/Core/Network/dio_client.dart';
import 'package:aura_movil/features/ConversacionAura/Domain/Repositories/conversacion_repository.dart';
import 'package:aura_movil/features/ConversacionAura/Domain/UseCase/crear_nueva_conversacion.dart';
import 'package:aura_movil/features/ConversacionAura/Domain/UseCase/eliminar_conversacion.dart';
import 'package:aura_movil/features/ConversacionAura/Domain/UseCase/obtener_conversaciones.dart';
import 'package:aura_movil/features/ConversacionAura/Presentation/providers/conversaciones_provider.dart';
import 'package:get_it/get_it.dart';
final getIt = GetIt.instance;

void setupDIConversacion() {
  // DioClient (si no está registrado ya)
  if (!getIt.isRegistered<DioClient>()) {
    getIt.registerLazySingleton<DioClient>(() => DioClient());
  }

  // DataSources
  getIt.registerLazySingleton<ConversacionRemoteDataSource>(
    () => ConversacionRemoteDataSourceImpl(getIt<DioClient>()),
  );

  // Repositories
  getIt.registerLazySingleton<ConversacionRepository>(
    () => ConversacionRepositoryImpl(getIt<ConversacionRemoteDataSource>()),
  );

  // UseCases
  getIt.registerLazySingleton(() => ObtenerConversaciones(getIt()));
  getIt.registerLazySingleton(() => EliminarConversacion(getIt()));
  getIt.registerLazySingleton(() => CrearNuevaConversacion(getIt()));

  // Providers
  getIt.registerFactory(
    () => ConversacionesProvider(
      obtenerConversacionesUseCase: getIt(),
      eliminarConversacionUseCase: getIt(),
      crearNuevaConversacionUseCase: getIt(),
    ),
  );
}

// Función para usar en main.dart
void initDI() {
  setupDIConversacion();
  // Aquí puedes agregar otras configuraciones de DI
}
