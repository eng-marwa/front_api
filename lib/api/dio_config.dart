import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:front_api/api/api_constants.dart';
import 'package:front_api/api/app_exception.dart';

class DioConfig {
  DioConfig._();

  static final DioConfig instance = DioConfig._();
  static final Duration _timeout = const Duration(seconds: 10);

  Dio get dio => Dio()
    ..options.baseUrl = ApiConstants.baseUrl
    ..options.connectTimeout = _timeout
    ..options.receiveTimeout = _timeout
    // ..options.queryParameters = {'': ''}
    ..options.responseType = ResponseType.json
    ..options.headers = {'Content-Type': 'application/json'}
    ..interceptors.add(AppInterceptor())
    ..interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
}

class AppInterceptor extends InterceptorsWrapper {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.path == ApiConstants.loginEndPoint) {
      //skip adding token for login endpoint
      handler.next(options);
      return;
    }
    FlutterSecureStorage storage = const FlutterSecureStorage();
    storage.read(key: 'token').then((value) {
      if (value != null) {
        options.headers = {'Authorization': 'Bearer $value'};
        handler.next(options);
      }
    });
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    print(
      'Error: ${AppException.handleException(err.response?.statusCode ?? 0, err.response?.statusMessage ?? 'Unknown error')}',
    );
    handler.next(err);
  }
}
