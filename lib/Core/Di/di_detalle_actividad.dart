// lib/di_comunidad/di_detalle_actividad.dart

import 'package:aura_movil/features/DetalleActividad/Data/Repositories/actividad_repository_impl.dart';
import 'package:aura_movil/features/DetalleActividad/Data/DataSources/actividad_remote_datasource.dart';
import 'package:aura_movil/features/DetalleActividad/Domain/UseCase/registrar_interes_usecase.dart';
import 'package:aura_movil/features/DetalleActividad/Presentation/Providers/detalle_actividad_provider.dart' as Providers;
import 'package:aura_movil/features/DetalleActividad/Domain/Repositories/actividad_repository.dart';
import 'package:aura_movil/features/DetalleActividad/Presentation/Providers/detalle_actividad_provider.dart';
import 'package:get_it/get_it.dart';


final sl = GetIt.instance;

Future<void> initDetalleActividadDependencies() async {
  // Data Sources
  sl.registerLazySingleton<ActividadRemoteDataSource>(
    () => ActividadRemoteDataSourceImpl(),
  );

  // Repositories
  sl.registerLazySingleton<ActividadRepository>(
    () => ActividadRepositoryImpl(
      remoteDataSource: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => RegistrarInteresUseCase(sl()));
  sl.registerLazySingleton(() => Providers.CancelarRegistroUseCase());

  // Providers
  sl.registerFactory(
    () => DetalleActividadProvider(
      registrarInteresUseCase: sl(),
      cancelarRegistroUseCase: sl(),
    ),
  );
}

// Función principal para inicializar todas las dependencias de la comunidad
Future<void> initComunidadDependencies() async {
  await initDetalleActividadDependencies();
  // Aquí puedes agregar más inicializaciones de otros módulos
  // await initOtroModuloDependencies();
}
