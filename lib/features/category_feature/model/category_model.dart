import 'package:flutter/foundation.dart';

class CategoryModel {
  String? status;
  List<Category>?category;
  CategoryModel({required this.status, required this.category});
CategoryModel.fromJson(dynamic json){
  if(json['category']!=null){
    category=[];
    json['category'].forEach((value){
      category?.add(Category.fromJson(value));
    });
  }
}

}
class Category{
  int? id;
  String? title;
  List<SubCategory>?subCategory;
  Category({required this.id, required this.title, required this.subCategory});
  Category.fromJson(dynamic json){
    id=json['id'];
    title=json['title'];
    if(json['sub_category']!=null){
      subCategory=[];
      json['sub_category'].forEach((value){
        subCategory?.add(SubCategory.fromJson(value));
      });
    }
  }
}
class SubCategory{
  int? id;
   String? title;
   String? image;
   String? parentId;
  SubCategory({required this.id, required this.title, required this.image, required this.parentId});
  SubCategory.fromJson(dynamic json){
    id=json['id'];
    title=json['title'];
    parentId=json['parent_id'];
    image=json['image'];
  }
}
