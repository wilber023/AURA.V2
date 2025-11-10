import 'package:aura_movil/features/Ajustes/Data/DataSources/ajustes_local_datasource.dart';
import 'package:aura_movil/features/Ajustes/Data/Repositories/ajustes_repository_implement.dart';
import 'package:aura_movil/features/Ajustes/Domain/Repositories/ajustes_repository.dart';
import 'package:aura_movil/features/Ajustes/Domain/UseCase/cerrar_sesion_usecase.dart';
import 'package:aura_movil/features/Ajustes/Domain/UseCase/guardar_ajustes_usecase.dart';
import 'package:aura_movil/features/Ajustes/Domain/UseCase/obtener_ajustes_usecase.dart';
import 'package:aura_movil/features/Ajustes/Presentation/Providers/ajustes_provider.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart'; 
final sl = GetIt.instance;

Future<void> initAjustesDependencies() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Data Sources
  sl.registerLazySingleton<AjustesLocalDataSource>(
    () => AjustesLocalDataSourceImpl(sharedPreferences: sl()),
  );

  // Repositories
  sl.registerLazySingleton<AjustesRepository>(
    () => AjustesRepositoryImpl(localDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => ObtenerAjustesUseCase(sl()));
  sl.registerLazySingleton(() => GuardarAjustesUseCase(sl()));
  sl.registerLazySingleton(() => CerrarSesionUseCase(sl()));

  // Providers
  sl.registerFactory(
    () => AjustesProvider(
      obtenerAjustesUseCase: sl(),
      guardarAjustesUseCase: sl(),
      cerrarSesionUseCase: sl(),
    ),
  );
}


