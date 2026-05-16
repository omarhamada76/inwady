import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Onboarding
  // Bloc
  // sl.registerFactory(() => OnboardingBloc(sl()));

  // Use cases

  // Repository

  // Data sources

  //! Core
  // sl.registerLazySingleton(() => NetworkInfo(sl()));

  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Dio());
}
