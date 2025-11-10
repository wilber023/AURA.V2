import 'package:aura_movil/features/Login/Data/DataSources/auth_local_datasource.dart';
import 'package:aura_movil/features/Login/Data/DataSources/auth_remote_datasource.dart';
import 'package:aura_movil/features/Login/Presentation/Providers/auth_provider.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
 
import '../../features/Login/Data/Repositories/auth_repository_impl.dart';
import '../../features/Login/Domain/Repositories/auth_repository.dart';
 
import '../../features/Login/Domain/UseCases/login_usecase.dart';
import '../../features/Login/Domain/UseCases/register_usecase.dart';
import '../../features/Login/Domain/UseCases/logout_usecase.dart';
import '../../features/Login/Domain/UseCases/get_current_user_usecase.dart';
import '../../features/Login/Domain/UseCases/recover_password_usecase.dart';
 

final sl = GetIt.instance;

Future<void> init() async {
  // ========== External ==========
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => const FlutterSecureStorage());

  // ========== Data Sources ==========
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(secureStorage: sl()),
  );

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      client: sl(),
      baseUrl: 'https://tu-api.com/api', // Cambiar por tu URL real
    ),
  );

  // ========== Repositories ==========
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // ========== Use Cases ==========
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl()));
  sl.registerLazySingleton(() => RecoverPasswordUseCase(sl()));

  // ========== Providers ==========
  sl.registerFactory(
    () => AuthProvider(
      loginUseCase: sl(),
      registerUseCase: sl(),
      logoutUseCase: sl(),
      getCurrentUserUseCase: sl(),
      recoverPasswordUseCase: sl(),
    ),
  );
}
