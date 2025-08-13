import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../../features/coffee/data/datasources/coffee_local_data_source.dart';
import '../../features/coffee/data/datasources/coffee_remote_data_source.dart';
import '../../features/coffee/data/repositories/coffee_repository_impl.dart';
import '../../features/coffee/domain/repositories/coffee_repository.dart';
import '../../features/coffee/domain/usecases/get_random_coffee.dart';
import '../../features/coffee/domain/usecases/get_saved_coffee_images.dart';
import '../../features/coffee/domain/usecases/save_coffee_image.dart';
import '../../features/coffee/presentation/bloc/coffee_bloc.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // External dependencies
  getIt
    ..registerLazySingleton(http.Client.new)
    ..registerLazySingleton<CoffeeRemoteDataSource>(
      () => CoffeeRemoteDataSourceImpl(client: getIt()),
    )
    ..registerLazySingleton<CoffeeLocalDataSource>(
      CoffeeLocalDataSourceImpl.new,
    )
    ..registerLazySingleton<CoffeeRepository>(
      () => CoffeeRepositoryImpl(
        remoteDataSource: getIt(),
        localDataSource: getIt(),
      ),
    )
    
    ..registerLazySingleton(() => GetRandomCoffee(getIt()))
    ..registerLazySingleton(() => SaveCoffeeImage(getIt()))
    ..registerLazySingleton(() => GetSavedCoffeeImages(getIt()))

    ..registerFactory(
      () => CoffeeBloc(
        getRandomCoffee: getIt(),
        saveCoffeeImage: getIt(),
        getSavedCoffeeImages: getIt(),
      ),
    );
}