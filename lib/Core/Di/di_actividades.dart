// lib/di/di_actividades.dart

import 'package:aura_movil/Core/Network/dio_client.dart';
import 'package:aura_movil/features/Actividades/Data/Repositories/actividad_repository_impl.dart';
import 'package:aura_movil/features/Actividades/Data/DataSources/actividad_remote_datasource.dart';
import 'package:aura_movil/features/Actividades/Domain/UseCase/get_actividades_por_categoria_usecase.dart';
import 'package:aura_movil/features/Actividades/Domain/UseCase/get_actividades_usecase.dart';
import 'package:aura_movil/features/Actividades/Domain/repositories/actividad_repository.dart';
import 'package:aura_movil/features/Actividades/Presentation/providers/actividades_provider.dart';
import 'package:get_it/get_it.dart'; 
final getIt = GetIt.instance;

void setupActividadesDI() {
  // DataSources - Usar remote en lugar de local para microservicios
  getIt.registerLazySingleton<ActividadRemoteDataSource>(
    () => ActividadRemoteDataSourceImpl(getIt<DioClient>()),
  );

 getIt.registerLazySingleton<ActividadRepository>(
    () => ActividadRepositoryImpl(getIt<ActividadRemoteDataSource>()) as ActividadRepository,
  );

  // UseCases
  getIt.registerLazySingleton<GetActividadesUseCase>(
    () => GetActividadesUseCase(getIt()),
  );

  getIt.registerLazySingleton<GetActividadesPorCategoriaUseCase>(
    () => GetActividadesPorCategoriaUseCase(getIt()),
  );

  // Providers
  getIt.registerFactory<ActividadesProvider>(
    () => ActividadesProvider(
      getActividadesPorCategoriaUseCase: getIt(),
    ),
  );
}

// Función para inicializar todas las dependencias
void initializeDependencies() {
  setupActividadesDI();
  // Aquí puedes agregar otros módulos de DI
  // setupOtroModuloDI();
}
