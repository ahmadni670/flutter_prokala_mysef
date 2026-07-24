import 'package:dio/dio.dart';
import 'package:prokala_myself/features/cart_feature/model/cart_model.dart';
import 'package:prokala_myself/features/cart_feature/services/cart_api_services.dart';

class CartRepository {
  final CartApiServices _cartApiServices=CartApiServices();
  ///Add to cart
  Future<void>addToCartRepository(String id) async {
    await _cartApiServices.callAddToCartApi(id);
  }
  ///Show cart
  Future<CartModel>showCartRepository() async {
    Response response=await _cartApiServices.callShowCart();
    CartModel cartModel=CartModel.fromJson(response.data);
    return cartModel;
  }
  ///Change cart count
  Future<String>changeCartCountRepository(
      {required String pId,required String cartId,required String newCount}) async {
final Response response=await _cartApiServices.callChangeCartCountApi(pId: pId, cartId: cartId, newCount: newCount);
    print(response.data['total_cart']);
return response.data['total_cart'].toString();

  }
  ///Delete Item
  Future<void>deleteItemRepository(String cartId) async {
    await _cartApiServices.callDeleteItemApi(cartId);
  }
}