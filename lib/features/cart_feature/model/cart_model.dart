class CartModel {
  int? cartTotal;
  int? cartCount;
  List<Cart>?cart;

  CartModel({this.cartTotal, this.cartCount, this.cart});

  CartModel.fromJson(dynamic json){
    cartTotal=json['cart_total'];
    cartCount=json['cart_count'];
    if(json['cart']!=null){
      cart=[];
      json['cart'].forEach((v){
        cart?.add(Cart.fromJson(v));
      });

    }
  }
}
class Cart{
  int? cartId;
   int? productId;
   String? productTitle;
   String? productImage;
   int? count;
   int? productPrice;
   int? deliveryPrice;
  Cart(this.cartId, this.productId, this.productTitle, this.productImage, this.count, this.productPrice, this.deliveryPrice);
Cart.fromJson(dynamic json){
  cartId=json['cart_id'];
  productId=json['product_id'];
  productTitle=json['product_title'];
  productImage=json['product_image'];
  count=json['count'];
  productPrice=json['product_price'];
  deliveryPrice=json['delivery_price'];
}

}