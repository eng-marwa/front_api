import 'package:dio/dio.dart';
import 'package:front_api/api/api_result.dart';
import 'package:front_api/model/login_request.dart';
import 'package:front_api/model/login_response.dart';
import 'package:retrofit/retrofit.dart';
import 'api_constants.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST(ApiConstants.loginEndPoint)
  Future<ApiResult<LoginResponse>> login(LoginRequest request);
}
