class FavoriteModel {
int? status;
List<Favorites>? favorites;
FavoriteModel({ this.status, this.favorites});
FavoriteModel.fromJson(dynamic json){
  status=json['status'];
  if(json['favorites']!=null){
    favorites=[];
    json['favorites'].forEach((value){
      favorites!.add(Favorites.fromJson(value));
    });
  }
}
}

class Favorites{
  int? id;
  String? productImage;
  String? productTitle;
  String? productPrice;
  int? productId;
  Favorites({required this.id,required this.productImage,required this.productTitle,required this.productPrice,
    required this.productId});
Favorites.fromJson(dynamic json){
  id=json['id'];
  productImage=json['product_image'];
  productTitle=json['product_title'];
  productPrice=json['product_price'];
  productId=json['product_id'];
}
}
