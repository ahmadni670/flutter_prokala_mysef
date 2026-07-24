import 'package:dio/dio.dart';
import 'package:prokala_myself/features/public_features/function/secure_storage.dart';

import '../../../const/connection.dart';

class DetailApiServices {
  final Dio _dio=Dio();
  Future<Response>CallDetailProductApi(String id) async {
    final token=await SecureStorage().getUserToken()?? false;
    final Response response=await _dio.get('$apiUrl/product/$id/$token');
    return response;

  }
}