import 'package:alex_task/core/network/api_result.dart';
import 'package:alex_task/features/auth/data/model/login_request_model.dart';
import 'package:alex_task/features/auth/domain/use_cases/login_use_case.dart';
import 'package:alex_task/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase _loginUseCase;

  AuthCubit(this._loginUseCase) : super(AuthState.initial());

  Future<void> login(String username, String password) async {
    emit(AuthState.loading());
    ApiResult result = await _loginUseCase.call(
      LoginRequestModel(username: username, password: password),
    );
    result.when(
      success: (data) {
        emit(AuthState.authenticated(data));
      },
      error: (error) {
        emit(AuthState.error(error.message));
      },
    );
  }
}
