import 'package:alex_task/core/network/api_result.dart';
import 'package:alex_task/features/auth/data/datasource/remote_data_source.dart';
import 'package:alex_task/features/auth/data/model/login_request_model.dart';
import 'package:alex_task/features/auth/data/model/login_response_model.dart';

abstract class AuthRepository{
  Future<ApiResult<LoginResponseModel>>login(LoginRequestModel request);

}

class AuthRepositoryImpl implements AuthRepository{
  final RemoteDataSource _remoteDataSource;
  AuthRepositoryImpl(this._remoteDataSource);
  @override
  Future<ApiResult<LoginResponseModel>> login(LoginRequestModel request) {
    return _remoteDataSource.login(request);
  }

}