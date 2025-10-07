import 'package:dio/dio.dart';
import 'package:expense_tracker/data/repositories/user/user_repository.dart';
import 'package:expense_tracker/data/repositories/user/user_repository_local.dart';
import 'package:expense_tracker/data/repositories/user/user_repository_remote.dart';
import 'package:expense_tracker/data/services/local/dao/user_dao.dart';
import 'package:expense_tracker/data/services/local/database_helper.dart';
import 'package:expense_tracker/data/services/remote/api_client.dart';
import 'package:expense_tracker/domain/use_cases/user/get_user.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDI() {
  // Single Dio instance
  getIt.registerLazySingleton(() => Dio(
    BaseOptions(
      baseUrl: "https://yourapi.com/",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
    ),
  ));

  // DatabaseHelper singleton
  getIt.registerLazySingleton(() => DatabaseHelper());

  // DAO singleton
  getIt.registerLazySingleton(() => UserDataDao(getIt<DatabaseHelper>()));


  // ApiClient with injected Dio
  getIt.registerLazySingleton(() => ApiClient(dio: getIt<Dio>()));

  // Repository
  getIt.registerLazySingleton<UserRepository>(
          () => UserRepositoryRemote(getIt<ApiClient>()));

  // // Local Repository
  // getIt.registerLazySingleton<UserRepository>(
  //         () => UserRepositoryLocal(getIt<UserDataDao>()));

  // Use Cases can be registered here as well
  getIt.registerLazySingleton<GetUserUseCase>(
      () => GetUserUseCase(getIt<UserRepository>())
  );
}
