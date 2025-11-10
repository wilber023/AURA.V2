import 'package:aura_movil/features/Home/Presentation/Providers/home_provider.dart';
import 'package:get_it/get_it.dart'; 

final homeLocator = GetIt.instance;

void setupHomeDependencies() {

  homeLocator.registerFactory<HomeProvider>(
    () => HomeProvider(),
  );
}
