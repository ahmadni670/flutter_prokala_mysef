import 'package:dio/dio.dart';
import 'package:prokala_myself/features/authication_features/services/auth_api_services.dart';

class AuthRepository {
final AuthApiServices _authApiServices=AuthApiServices();
///entry
Future<String?>fetchAuthApi(String phoneNumber) async {
  final Response response=await _authApiServices.CallAuthApi(phoneNumber);
  final String? token=response.data['token'];
  return token;
}
///logout
Future<void>fetchLogoutApi() async {
  print('22222222222222222');
  await _authApiServices.callLogoutApi();
  print('333333333333333333');
}
}