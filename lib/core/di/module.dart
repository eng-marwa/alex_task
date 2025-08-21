import 'package:alex_task/core/network/dio_config.dart';
import 'package:alex_task/features/auth/data/datasource/auth_service.dart';
import 'package:alex_task/features/auth/data/datasource/remote_data_source.dart';
import 'package:alex_task/features/auth/domain/repository/auth_repository.dart';
import 'package:alex_task/features/auth/domain/use_cases/login_use_case.dart';
import 'package:alex_task/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

GetIt getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<Dio>(() => DioConfig.getDio());
  getIt.registerLazySingleton<AuthService>(() => AuthService(getIt()));
  getIt.registerFactory<RemoteDataSource>(() => RemoteDataSourceImpl(getIt()));
  getIt.registerFactory<AuthRepository>(() => AuthRepositoryImpl(getIt()));
  getIt.registerFactory<LoginUseCase>(() => LoginUseCase(getIt()));
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt()));
}
