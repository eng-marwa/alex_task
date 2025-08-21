import 'package:alex_task/core/network/api_exception.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'api_result.freezed.dart';
@freezed
class ApiResult<T> with _$ApiResult<T> {
  factory ApiResult.success(T data) = Success<T>;

  factory ApiResult.error(ApiException error) = Error<T>;
}
