import 'package:aura_movil/features/CrearPoust/Data/Repositories/crear_post_repository_impl.dart';
import 'package:aura_movil/features/CrearPoust/Domian/Repositories/crear_post_repository.dart';
import 'package:aura_movil/features/CrearPoust/Domian/UseCase/crear_post_usecase.dart';
import 'package:aura_movil/features/CrearPoust/Presentation/Providers/crear_poust_provider.dart';
import 'package:aura_movil/features/CrearPoust/Data/DataSources/crear_post_remote_data_source.dart';
import 'package:aura_movil/Core/Network/dio_client.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';


// Lista de providers para el feature 'CrearPoust'
List<SingleChildWidget> crearPoustProviders = [
  // 0. DioClient (singleton)
  Provider<DioClient>(
    create: (_) => DioClient(),
  ),

  // 1. DataSource
  // Proveemos el DataSource remoto con DioClient
  ProxyProvider<DioClient, CrearPostRemoteDataSource>(
    update: (_, dioClient, __) => CrearPostRemoteDataSourceImpl(dioClient),
  ),

  // 2. Repositorio
  // Proveemos la implementación concreta para la interfaz abstracta
  ProxyProvider<CrearPostRemoteDataSource, CrearPostRepository>(
    update: (_, dataSource, __) => CrearPostRepositoryImpl(dataSource),
  ),

  // 3. UseCase
  // Creamos el UseCase y le inyectamos el Repositorio
  ProxyProvider<CrearPostRepository, CrearPostUseCase>(
    update: (_, repository, __) => CrearPostUseCase(repository),
  ),

  // 4. Provider/ViewModel - Simplificado sin UseCase
  ChangeNotifierProvider(
    create: (_) => CrearPoustProvider(),
  ),
];
