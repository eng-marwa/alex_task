import 'package:alex_task/core/network/api_constants.dart';
import 'package:alex_task/core/network/api_exception.dart';
import 'package:alex_task/core/network/api_result.dart';
import 'package:alex_task/features/auth/data/model/login_request_model.dart';
import 'package:alex_task/features/auth/data/model/login_response_model.dart';
import 'package:dio/dio.dart';

class AuthService {
  final Dio _dio;
  AuthService(this._dio) ;
  Future<ApiResult<LoginResponseModel>> login(
    LoginRequestModel requestModel,
  ) async {
    try {
      Response response = await _dio.post(
        ApiConstants.loginEndpoint,
        data: requestModel.toJson(),
      );
      if (response.statusCode == 200) {
        return ApiResult.success(LoginResponseModel.fromJson(response.data));
      } else {
        return ApiResult.error(
          ApiException(
            message: response.statusMessage ?? 'Unknown error',
            statusCode: response.statusCode,
          ),
        );
      }
    } on DioException catch (error) {
      return ApiResult.error(fromDioException(error));
    } catch (e) {
      return ApiResult.error(ApiException(message: e.toString()));
    }
  }
}
