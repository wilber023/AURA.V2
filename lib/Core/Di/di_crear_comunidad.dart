import 'package:aura_movil/features/CrearComunidad/Data/Repositories/comunidad_repository_impl.dart';
import 'package:aura_movil/features/CrearComunidad/Data/datasources/comunidad_remote_datasource.dart';
import 'package:aura_movil/features/CrearComunidad/Presentation/providers/crear_comunidad_provider.dart';
import 'package:aura_movil/features/CrearComunidad/domain/repositories/comunidad_repository.dart';
import 'package:aura_movil/features/CrearComunidad/domain/usecase/crear_comunidad_usecase.dart';
import 'package:get_it/get_it.dart';


final sl = GetIt.instance;

Future<void> initComunidadDependencies() async {
  // Data Sources
  sl.registerLazySingleton<ComunidadRemoteDataSource>(
    () => ComunidadRemoteDataSourceImpl(),
  );

  // Repositories
  sl.registerLazySingleton<ComunidadRepository>(
    () => ComunidadRepositoryImpl(sl<ComunidadRemoteDataSource>()),
  );

  // Use Cases
  sl.registerLazySingleton<CrearComunidadUseCase>(
    () => CrearComunidadUseCase(sl<ComunidadRepository>()),
  );

  // Providers
  sl.registerFactory<CrearComunidadProvider>(
    () => CrearComunidadProvider(sl<CrearComunidadUseCase>()),
  );
}
