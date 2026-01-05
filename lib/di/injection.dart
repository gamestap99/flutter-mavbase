import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:mavbase/core/network/api_service.dart';
import 'package:mavbase/core/network/dio_client.dart';
import 'package:mavbase/core/network/network_info.dart';
import 'package:mavbase/data/repositories/home_repository_impl.dart';
import 'package:mavbase/domain/blocs/home/home_bloc.dart';
import 'package:mavbase/domain/blocs/settings/settings_bloc.dart';
import 'package:mavbase/domain/repositories/home_repository.dart';

/// Global GetIt instance
final sl = GetIt.instance;

/// Initialize all dependencies
Future<void> initDependencies() async {
  // ============================================================
  // Core
  // ============================================================
  
  // Dio Client (singleton)
  sl.registerLazySingleton<DioClient>(() {
    final client = DioClient.instance;
    client.init();
    return client;
  });

  // Network Info
  sl.registerLazySingleton<Connectivity>(() => Connectivity());
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(connectivity: sl()),
  );

  // API Service
  sl.registerLazySingleton<ApiService>(
    () => ApiService(
      dioClient: sl(),
      networkInfo: sl(),
    ),
  );

  // ============================================================
  // Repositories
  // ============================================================
  
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(apiService: sl()),
  );

  // ============================================================
  // BLoCs
  // ============================================================
  
  // Factory - create new instance each time
  sl.registerFactory<HomeBloc>(
    () => HomeBloc(repository: sl()),
  );

  // Singleton - shared across app for global state (theme)
  sl.registerLazySingleton<SettingsBloc>(
    () => SettingsBloc(),
  );
}

/// Reset all dependencies (useful for testing)
Future<void> resetDependencies() async {
  await sl.reset();
}
