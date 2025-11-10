// lib/di/di_recuperar_password.dart

import 'package:aura_movil/features/RecuperarPassword/Data/DataSources/recuperar_password_datasource.dart';
import 'package:aura_movil/features/RecuperarPassword/Data/DataSources/recuperar_password_datasource_impl.dart';
import 'package:aura_movil/features/RecuperarPassword/Data/Repositories/recuperar_password_repository_impl.dart';
import 'package:aura_movil/features/RecuperarPassword/Domain/Repositories/recuperar_password_repository.dart';
import 'package:aura_movil/features/RecuperarPassword/Domain/UseCase/enviar_enlace_recuperacion_use_case.dart';
import 'package:aura_movil/features/RecuperarPassword/Presentation/Providers/recuperar_password_provider.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependenciesRecuperarPassword() {
  // DataSource
  getIt.registerLazySingleton<RecuperarPasswordDataSource>(
    () => RecuperarPasswordDataSourceImpl(),
  );

  // Repository
  getIt.registerLazySingleton<RecuperarPasswordRepository>(
    () => RecuperarPasswordRepositoryImpl(getIt<RecuperarPasswordDataSource>()),
  );

  // UseCase
  getIt.registerLazySingleton<EnviarEnlaceRecuperacionUseCase>(
    () => EnviarEnlaceRecuperacionUseCase(getIt<RecuperarPasswordRepository>()),
  );

  // Provider
  getIt.registerFactory<RecuperarPasswordProvider>(
    () => RecuperarPasswordProvider(
      enviarEnlaceUseCase: getIt<EnviarEnlaceRecuperacionUseCase>(),
    ),
  );
}
