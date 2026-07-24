import 'package:dio/dio.dart';
import 'package:prokala_myself/features/public_features/function/secure_storage.dart';

import '../../../const/connection.dart';

class AuthApiServices {
  final Dio _dio = Dio();
///entry
  Future<Response> CallAuthApi(String phoneNumber) async {
    final Response response = await _dio.post(
      '$apiUrl/login',
      queryParameters: {'mobile': phoneNumber},
    );
    return response;
  }
  ///logout
  Future<Response> callLogoutApi() async {
    print('111111111111111111');
    final token=await SecureStorage().getUserToken();
    final Response response = await _dio.get(
      '$apiUrl/logout/$token',
    );
    return response;
  }

}
