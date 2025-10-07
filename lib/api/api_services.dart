import 'package:dio/dio.dart';
import 'package:front_api/api/api_constants.dart';
import 'package:front_api/api/api_exception.dart';
import 'package:front_api/api/api_response.dart';
import 'package:front_api/api/api_result.dart';
import 'package:front_api/api/app_exception.dart';
import 'package:front_api/api/dio_config.dart';
import 'package:front_api/model/login_request.dart';
import 'package:front_api/model/login_response.dart';

class ApiServices {
  ApiServices._();

  static final ApiServices instance = ApiServices._();

  Future<ApiResult<LoginResponse>> login(
   LoginRequest request
  ) async {
    try {
      Dio dio = DioConfig.instance.dio;
      Response response = await dio.post(
        ApiConstants.loginEndPoint,
        data: request.toJson(),
      );
      if (response.statusCode == 200) {
        //login successful
        return Success<LoginResponse>(LoginResponse.fromJson(response.data));
      } else {

        return Failure(
          ApiException(
            statusCode: response.statusCode,
            message: response.statusMessage,
          ),
        );
      }
    } on DioException catch (e) {
      return Failure(
        AppException.handleException(
          e.response?.statusCode ?? 0,
          e.response?.statusMessage ?? 'Unknown error',
        ),
      );
    }
  }
}
