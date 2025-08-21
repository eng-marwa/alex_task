import 'package:alex_task/features/auth/data/model/login_response_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';
@freezed
class AuthState with _$AuthState {
  factory AuthState.initial() = Initial;

  factory AuthState.authenticated(LoginResponseModel data) = Authenticated;


  factory AuthState.loading() = Loading;

  factory AuthState.error(String message) = Error;
}
