import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import 'core/constants/app_constants.dart';
import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';

final GetIt sl = GetIt.instance;

/// Initializes the service locator with all dependencies.
Future<void> init() async {
  // External dependencies
  final sharedPrefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPrefs);
  sl.registerLazySingleton<Connectivity>(Connectivity.new);
  sl.registerLazySingleton<Dio>(() => Dio());

  // Core services
  sl.registerLazySingleton<NetworkInfo>(() => ConnectivityNetworkInfo(sl()));
  sl.registerLazySingleton<DioClient>(
    () => DioClient(
      dio: sl(),
      authTokenProvider: () async =>
          sl<SharedPreferences>().getString(AppConstants.keyAuthToken),
    )..configureInterceptors(),
  );

  // Data sources
  // sl.registerLazySingleton<RemoteDataSource>(() => RemoteDataSourceImpl(sl()));
  // sl.registerLazySingleton<LocalDataSource>(() => LocalDataSourceImpl(sl()));

  // Repositories
  // sl.registerLazySingleton<ExampleRepository>(() => ExampleRepositoryImpl(remote: sl(), local: sl(), networkInfo: sl()));

  // Use cases
  // sl.registerLazySingleton(() => GetStudentsUseCase(sl()));

  // Blocs / Cubits
  // sl.registerFactory(() => StudentsBloc(getStudents: sl()));
}
