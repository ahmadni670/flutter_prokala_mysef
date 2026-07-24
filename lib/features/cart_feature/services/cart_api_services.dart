import 'package:dio/dio.dart';
import 'package:prokala_myself/const/connection.dart';
import 'package:prokala_myself/features/public_features/function/secure_storage.dart';

class CartApiServices {
  final Dio _dio=Dio();
  ///Add to cart
  Future<Response>callAddToCartApi(String id) async {
    final token=await SecureStorage().getUserToken();
    Response response=await _dio.get('$apiUrl/add-to-cart/$id/$token');
    print('$apiUrl/add-to-cart/$id/$token');
    return response;
  }
  ///Show cart
  Future<Response>callShowCart() async {
    final token=await SecureStorage().getUserToken();
    print(token);
    final Response response=await _dio.get('$apiUrl/show-cart/$token');
    return response;
  }
  ///Change cart count
  Future<Response>callChangeCartCountApi({required String pId,required String cartId,required String newCount}) async {
    final token=await SecureStorage().getUserToken();
    final Response response=await _dio.get('$apiUrl/cart/change-count/$pId/$cartId/$newCount/$token');
    return response;
  }
  ///Delete Item
  Future<Response>callDeleteItemApi(String cartId) async {
    final Response response=await _dio.get('$apiUrl/cart/delete-one/$cartId');
    return response;
  }
}
