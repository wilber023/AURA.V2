// lib/Core/Di/recuperar_password_di.dart

import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../../features/RecuperarPassword/Data/DataSources/recuperar_password_datasource.dart';
import '../../features/RecuperarPassword/Data/DataSources/recuperar_password_datasource_impl.dart';
import '../../features/RecuperarPassword/Data/Repositories/recuperar_password_repository_impl.dart';
import '../../features/RecuperarPassword/Domain/Repositories/recuperar_password_repository.dart';
import '../../features/RecuperarPassword/Domain/UseCase/enviar_enlace_recuperacion_use_case.dart';
import '../../features/RecuperarPassword/Presentation/Providers/recuperar_password_provider.dart';

List<SingleChildWidget> recuperarPasswordProviders = [
  // 1. DataSource
  Provider<RecuperarPasswordDataSource>(
    create: (_) => RecuperarPasswordDataSourceImpl(),
  ),

  // 2. Repository
  ProxyProvider<RecuperarPasswordDataSource, RecuperarPasswordRepository>(
    update: (_, dataSource, __) => RecuperarPasswordRepositoryImpl(dataSource),
  ),

  // 3. UseCase
  ProxyProvider<RecuperarPasswordRepository, EnviarEnlaceRecuperacionUseCase>(
    update: (_, repository, __) => EnviarEnlaceRecuperacionUseCase(repository),
  ),

  // 4. Provider/ViewModel
  ChangeNotifierProxyProvider<EnviarEnlaceRecuperacionUseCase, RecuperarPasswordProvider>(
    create: (context) => RecuperarPasswordProvider(
      enviarEnlaceUseCase: context.read<EnviarEnlaceRecuperacionUseCase>(),
    ),
    update: (_, useCase, provider) => provider ?? RecuperarPasswordProvider(
      enviarEnlaceUseCase: useCase,
    ),
  ),
];
