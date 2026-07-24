import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:prokala_myself/features/category_feature/model/all_category_model.dart';
import 'package:prokala_myself/features/category_feature/model/category_model.dart';
import 'package:prokala_myself/features/category_feature/services/category_api_services.dart';

class CategoryRepository {
  final CategoryApiServices categoryApiServices=CategoryApiServices();
  ///category
  Future<CategoryModel> fetchCategory() async {
   Response response=await categoryApiServices.callCategoryApi();
try{  final CategoryModel categoryModel=CategoryModel.fromJson(response.data);
return categoryModel;
}catch (e, s) {
  print(e);
  print(s);
  rethrow;
}
}
/// all category
Future<AllCategoryModel>fetchAllCategory(String id) async {
   Response response= await categoryApiServices.callAllCategoryApi(id);
   print('bbbbbbbbbbbb');
    AllCategoryModel allCategoryModel=AllCategoryModel.fromJson(response.data);

    return allCategoryModel;
}
}
