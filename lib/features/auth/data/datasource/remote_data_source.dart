import 'package:alex_task/core/network/api_result.dart';
import 'package:alex_task/features/auth/data/datasource/auth_service.dart';
import 'package:alex_task/features/auth/data/model/login_request_model.dart';
import 'package:alex_task/features/auth/data/model/login_response_model.dart';

abstract class RemoteDataSource {
  Future<ApiResult<LoginResponseModel>> login(LoginRequestModel requestModel);
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final AuthService _authService;

  RemoteDataSourceImpl(this._authService);

  @override
  Future<ApiResult<LoginResponseModel>> login(LoginRequestModel requestModel) {
    return _authService.login(requestModel);
  }
}
