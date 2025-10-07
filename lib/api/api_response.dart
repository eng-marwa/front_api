import 'package:front_api/api/api_exception.dart';

sealed class ApiResponse<T> {
  const ApiResponse();
}
//
// class Success<T> extends ApiResponse<T> {
//   final T data;
//
//   const Success(this.data);
// }
//
// class Failure<T> extends ApiResponse<T> {
//   final ApiException exception;
//
//   const Failure(this.exception);
// }
//
// class Loading<T> extends ApiResponse<T> {
//   const Loading();
// }
