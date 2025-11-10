import 'package:aura_movil/features/Comunidad/Data/DataSources/grupo_local_datasource.dart';
import 'package:aura_movil/features/Comunidad/Data/Repositories/grupo_repository_impl.dart';
import 'package:aura_movil/features/Comunidad/Domain/Repositories/grupo_repository.dart';
import 'package:aura_movil/features/Comunidad/Domain/Usecase/get_grupos_sugeridos_usecase.dart';
import 'package:aura_movil/features/Comunidad/Domain/Usecase/get_mis_grupos_usecase.dart';
import 'package:aura_movil/features/Comunidad/Presentation/Providers/comunidad_provider.dart';
import 'package:get_it/get_it.dart';

 
final sl = GetIt.instance;

Future<void> initComunidadDependencies() async {
  // DataSources
  sl.registerLazySingleton<GrupoLocalDataSource>(
    () => GrupoLocalDataSourceImpl(),
  );

  // Repositories
  sl.registerLazySingleton<GrupoRepository>(
    () => GrupoRepositoryImpl(sl()),
  );

  // UseCases
  sl.registerLazySingleton(() => GetMisGruposUseCase(sl()));
  sl.registerLazySingleton(() => GetGruposSugeridosUseCase(sl()));

  // Providers
  sl.registerFactory(
    () => ComunidadProvider(
      getMisGruposUseCase: sl(),
      getGruposSugeridosUseCase: sl(),
    ),
  );
}
