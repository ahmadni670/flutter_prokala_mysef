import 'package:dio/dio.dart';
import 'package:prokala_myself/const/connection.dart';

class CategoryApiServices {
  final Dio _dio=Dio();
  ///call category
  Future<Response>callCategoryApi() async {
    final Response response=await _dio.get('http://programmingshow.ir/api/api/get-menu-category');
    return response;
  }
///call all category
Future<Response>callAllCategoryApi(String id) async {
    print('aaaaaaaaaa');
    Response response=await _dio.get('$apiUrl/product-category/$id');
    print('$apiUrl/product-category/$id');
    return response;
}
}

