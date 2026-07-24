import 'package:dio/dio.dart';
import 'package:prokala_myself/features/home_features/model/home_model.dart';
import 'package:prokala_myself/features/home_features/services/home_api.dart';

class HomeRepository {
  HomeApiServices homeApiServices=HomeApiServices();
  Future<dynamic>CallIndexApi()async{
    Response response= await homeApiServices.callHomeApi();
    HomeModel homeModel=HomeModel.fromJson(response.data);
    return homeModel;
  }
}