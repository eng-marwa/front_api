import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:front_api/api/api_response.dart';
import 'package:front_api/api/api_result.dart';
import 'package:front_api/api/api_service.dart';
import 'package:front_api/api/api_services.dart';
import 'package:front_api/api/dio_config.dart';
import 'package:front_api/model/login_request.dart';
import 'package:front_api/model/login_response.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late ApiServices apiServices;
  LoginResponse? loginResponse;
  String? errorMessage;

  @override
  void initState() {
    apiServices = ApiServices.instance;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          if (loginResponse == null && errorMessage == null)
            Center(child: CircularProgressIndicator())
          else if (loginResponse != null)
            Text('Login Successful! Token: ${loginResponse!.token}')
          else if (errorMessage != null)
            Text('Error: $errorMessage'),
          SizedBox(height: 100),
          ElevatedButton(
            onPressed: () {
              _login();
            },
            child: Text('Login'),
          ),
        ],
      ),
    );
  }

  Future<void> _login() async {
    // ApiResult<LoginResponse> result = await apiServices.login(
    //   LoginRequest(userName: 'emilys', password: 'emilyspass'),
    // );
    ApiResult<LoginResponse> result = await ApiService(
      DioConfig.instance.dio,
    ).login(LoginRequest(userName: 'emilys', password: 'emilyspass'));
    result.when(
      success: (data) {
        setState(() {
          loginResponse = data;
          _saveToken(data.token);
          errorMessage = null;
        });
      },
      failure: (exception) {
        setState(() {
          loginResponse = null;
          errorMessage = exception.message;
        });
      },
    );
  }

  Future<void> _saveToken(String token) async {
    FlutterSecureStorage storage = FlutterSecureStorage();
    await storage.write(key: 'token', value: token);
    print('Token saved to secure storage');
  }

  // Future<void> _login() async {
  //   ApiResponse<LoginResponse> response = await apiServices.login(
  //     LoginRequest(userName: 'emilys', password: 'emilyspass'),
  //   );
  //   if (response is Success<LoginResponse>) {
  //     //login successful
  //     setState(() {
  //       loginResponse = response.data;
  //       errorMessage = null;
  //     });
  //   } else if (response is Failure) {
  //     setState(() {
  //       errorMessage = (response as Failure).exception.message;
  //       loginResponse = null;
  //     });
  //   } else {
  //     setState(() {
  //       loginResponse = null;
  //       errorMessage = null;
  //     });
  //   }
  // }
}
