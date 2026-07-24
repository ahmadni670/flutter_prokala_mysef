import 'package:dio/dio.dart';
import 'package:prokala_myself/const/connection.dart';

class SearchApiServices {
  final Dio _dio=Dio();
  Future<Response>callSearchApi(String search) async {
    print('11111111111');
    Response response=await _dio.post('$apiUrl/product-search',queryParameters: {
      'search':search
    });
    print('222222222222222');
    return response;
  }

}