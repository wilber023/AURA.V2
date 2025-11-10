import 'package:aura_movil/features/Profile/Data/DataSources/profile_local_datasource.dart';
import 'package:aura_movil/features/Profile/Data/DataSources/profile_remote_data_source.dart';
import 'package:aura_movil/features/Profile/Data/Repositories/profile_repository_impl.dart';
import 'package:aura_movil/features/Profile/Domain/Repositories/profile_repository.dart';
import 'package:aura_movil/features/Profile/Domain/UseCase/get_usuario_usecase.dart';
import 'package:aura_movil/features/Profile/Presentation/Providers/profile_provider.dart';
import 'package:aura_movil/Core/Network/dio_client.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

List<SingleChildWidget> profileProviders = [
  // 1. DioClient (singleton)
  Provider<DioClient>(
    create: (_) => DioClient(),
  ),

  // 2. Local DataSource (necesario para la implementación actual)
  Provider<ProfileLocalDatasource>(
    create: (_) => ProfileLocalDatasourceImpl(),
  ),

  // 3. Remote DataSource
  ProxyProvider<DioClient, ProfileRemoteDataSource>(
    update: (_, dioClient, __) => ProfileRemoteDataSourceImpl(dioClient),
  ),

  // 4. Repository
  ProxyProvider2<ProfileLocalDatasource, ProfileRemoteDataSource, ProfileRepository>(
    update: (_, localDataSource, remoteDataSource, __) => ProfileRepositoryImpl(
      localDatasource: localDataSource,
      remoteDataSource: remoteDataSource,
    ),
  ),

  // 4. UseCase
  ProxyProvider<ProfileRepository, GetUsuarioUseCase>(
    update: (_, repository, __) => GetUsuarioUseCase(repository),
  ),

  // 5. Provider/ViewModel
  ChangeNotifierProxyProvider<GetUsuarioUseCase, ProfileProvider>(
    create: (context) => ProfileProvider(context.read<GetUsuarioUseCase>()),
    update: (_, useCase, provider) => provider ?? ProfileProvider(useCase),
  ),
];
