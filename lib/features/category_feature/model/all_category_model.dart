class AllCategoryModel {
   int? count;
  List<Product>? product;
  AllCategoryModel(this.count);
  AllCategoryModel.fromJson(dynamic json){
    count=json['count'];
    if(json['products']!=null){
      product=[];
      json['products'].forEach((value){
        product!.add(Product.fromJson(value));
      });
    }
  }

}
class Product{
   int? productId;
   String? productImage;
   String? productTitle;
   String? productPrice;
  Product(
      {required this.productId,required this.productImage,required this.productTitle,required this.productPrice});
  Product.fromJson(dynamic json){
    productId=json['product_id'];
    productImage=json['product_image'];
    productTitle=json['product_title'];
    productPrice=json['product_price'];
  }
}