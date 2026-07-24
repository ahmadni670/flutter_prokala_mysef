import 'package:dio/dio.dart';
import 'package:prokala_myself/features/search_feature/model/search_model.dart';
import 'package:prokala_myself/features/search_feature/services/search_api_services.dart';

class SearchRepository {
  SearchApiServices searchApiServices=SearchApiServices();
  Future<SearchModel>fetchSearchApi(String search) async {
    print('3333333333333333');
    Response response=await searchApiServices.callSearchApi(search);
    print('444444444444444444444444');
    SearchModel searchModel=SearchModel.fromJson(response.data);
    print('55555555555555');
    return searchModel;
  }
}