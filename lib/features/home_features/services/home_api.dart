import 'package:dio/dio.dart';

import '../../../const/connection.dart';

class HomeApiServices {

  final Dio _dio=Dio();
  Future<Response> callHomeApi()async{
    _dio.options.connectTimeout=Duration(seconds: 20);
    _dio.options.receiveTimeout=Duration(seconds: 20);
    _dio.options.sendTimeout=Duration(seconds: 20);
    try{final Response response=await _dio.get('$apiUrl/index');
    return response;

    }
    on DioException catch (e) {
      print('TYPE: ${e.type}');
      print('MESSAGE: ${e.message}');
      print('ERROR: ${e.error}');
      print('URI: ${e.requestOptions.uri}');
      rethrow;
    }

  }
}