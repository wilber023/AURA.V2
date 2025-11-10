// lib/features/Diario/diario_di.dart
import 'package:aura_movil/features/Diario/Data/DataSources/diario_local_datasource.dart';

import 'package:aura_movil/features/Diario/Data/Repositories/diario_repository_impl.dart';
import 'package:aura_movil/features/Diario/Domain/Repositories/diario_repository.dart';
import 'package:aura_movil/features/Diario/Domain/UseCase/get_entradas_usecase.dart';
import 'package:aura_movil/features/Diario/Domain/UseCase/guardar_entradas_usecase.dart';
import 'package:aura_movil/features/Diario/Presentation/Providers/diario_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

List<SingleChildWidget> diarioProviders = [
  // 1. Datasource (Depende de SecureStorageService)
 

  // 2. Repository (Depende de Datasource)
  ProxyProvider<DiarioLocalDatasource, DiarioRepository>(
    update: (_, datasource, __) => DiarioRepositoryImpl(datasource),
  ),

  // 3. UseCases (Dependen de Repository)
  ProxyProvider<DiarioRepository, GetEntradasUseCase>(
    update: (_, repository, __) => GetEntradasUseCase(repository),
  ),
  ProxyProvider<DiarioRepository, GuardarEntradasUseCase>(
    update: (_, repository, __) => GuardarEntradasUseCase(repository),
  ),

  // 4. Provider/ViewModel (Depende de los UseCases)
  ChangeNotifierProxyProvider2<GetEntradasUseCase, GuardarEntradasUseCase, DiarioProvider>(
    create: (context) => DiarioProvider(
      context.read<GetEntradasUseCase>(),
      context.read<GuardarEntradasUseCase>(),
    ),
    update: (_, getUseCase, saveUseCase, provider) => 
        provider ?? DiarioProvider(getUseCase, saveUseCase),
  ),
];
