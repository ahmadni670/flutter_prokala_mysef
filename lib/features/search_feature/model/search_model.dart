import 'package:prokala_myself/features/category_feature/model/all_category_model.dart';

class SearchModel {
int? status;
List<SearchProducts>? searchProducts;
  SearchModel(this.status);
  SearchModel.fromJson(dynamic json){
    if(json['products']!=null){
      searchProducts=[];
      json['products'].forEach((value){
        searchProducts!.add(SearchProducts.fromJson(value));
      });
    }

  }
}
class SearchProducts extends Product{
  SearchProducts.fromJson(super.json) : super.fromJson();
  
}