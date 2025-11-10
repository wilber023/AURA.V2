  // lib/Core/Di/registro_injection.dart

  import 'package:aura_movil/features/Registro/Data/DataSources/registro_local_datasource.dart';
  import 'package:aura_movil/features/Registro/Data/DataSources/registro_remote_datasource.dart';
  import 'package:aura_movil/features/Registro/Domain/UseCase/completar_registro_usecase.dart';
  import 'package:aura_movil/features/Registro/Domain/UseCase/obtener_intereses_usecase.dart';
  import 'package:aura_movil/features/Registro/Domain/UseCase/registrar_usuario_usecase.dart';
  import 'package:aura_movil/features/Registro/Domain/UseCase/validar_email_usecase.dart';
  import 'package:aura_movil/features/Registro/Domain/UseCase/validar_username_usecase.dart';
  import 'package:get_it/get_it.dart'; 
  
  import '../../features/Registro/Data/Repositories/registro_repository_impl.dart';
  import '../../features/Registro/Domain/Repositories/registro_repository.dart';
  
  import '../../features/Registro/Presentation/Providers/registro_provider.dart';

  final sl = GetIt.instance;

  Future<void> initRegistro() async {
    // ========== Data Sources ==========
    if (!sl.isRegistered<RegistroLocalDataSource>()) {
      sl.registerLazySingleton<RegistroLocalDataSource>(
        () => RegistroLocalDataSourceImpl(secureStorage: sl()),
      );
    }

    if (!sl.isRegistered<RegistroRemoteDataSource>()) {
      sl.registerLazySingleton<RegistroRemoteDataSource>(
        () => RegistroRemoteDataSourceImpl(
          client: sl(),
          baseUrl: 'https://tu-api.com/api',
        ),
      );
    }

    // ========== Repositories ==========
    if (!sl.isRegistered<RegistroRepository>()) {
      sl.registerLazySingleton<RegistroRepository>(
        () => RegistroRepositoryImpl(
          remoteDataSource: sl(),
          localDataSource: sl(),
        ),
      );
    }

    // ========== Use Cases ==========
    if (!sl.isRegistered<RegistrarUsuarioUseCase>()) {
      sl.registerLazySingleton(() => RegistrarUsuarioUseCase(sl()));
    }
    
    if (!sl.isRegistered<CompletarRegistroUseCase>()) {
      sl.registerLazySingleton(() => CompletarRegistroUseCase(sl()));
    }
    
    if (!sl.isRegistered<ObtenerInteresesUseCase>()) {
      sl.registerLazySingleton(() => ObtenerInteresesUseCase(sl()));
    }
    
    if (!sl.isRegistered<ValidarUsernameUseCase>()) {
      sl.registerLazySingleton(() => ValidarUsernameUseCase(sl()));
    }
    
    if (!sl.isRegistered<ValidarEmailUseCase>()) {
      sl.registerLazySingleton(() => ValidarEmailUseCase(sl()));
    }

    // ========== Providers ==========
    sl.registerFactory(
      () => RegistroProvider(
        registrarUsuarioUseCase: sl(),
        completarRegistroUseCase: sl(),
        obtenerInteresesUseCase: sl(),
        validarUsernameUseCase: sl(),
        validarEmailUseCase: sl(),
      ),
    );
  }
