import 'package:alex_task/core/network/api_result.dart';
import 'package:alex_task/features/auth/data/model/login_request_model.dart';
import 'package:alex_task/features/auth/data/model/login_response_model.dart';
import 'package:alex_task/features/auth/domain/repository/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _authRepository;

  LoginUseCase(this._authRepository);

  Future<ApiResult<LoginResponseModel>> call(LoginRequestModel request) async {
    return await _authRepository.login(request);
  }
}
