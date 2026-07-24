import 'package:dio/dio.dart';
import 'package:prokala_myself/const/connection.dart';
import 'package:prokala_myself/features/public_features/function/secure_storage.dart';

class FavoriteApiServices {
  final Dio _dio=Dio();
  ///add to favorite
  Future<Response>callAddToFavoriteApi(String id)async{
    final  token=await SecureStorage().getUserToken();
    print('$apiUrl/add-favorite/$id/$token');
    final Response response=await _dio.get('$apiUrl/add-favorite/$id/$token');
    return response;
  }

///show favorite
Future<Response>callShowFavoriteApi() async {
    final token=await SecureStorage().getUserToken();
    final Response response=await _dio.get('$apiUrl/user-favorite/$token');
    return response;
}
///delete favorite
Future<Response>callDeleteApi(int id) async {

    print('$apiUrl/delete-favorite/$id');
    final Response response=await _dio.get('$apiUrl/delete-favorite/$id');
    print('111111111');
    return response;
}
}