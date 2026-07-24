import 'package:dio/dio.dart';
import 'package:prokala_myself/features/detail_product_features/model/detail_model.dart';
import 'package:prokala_myself/features/detail_product_features/services/detail_api_services.dart';

class DetailRepository {
 DetailApiServices _apiServices= DetailApiServices();
Future<DetailModel>FethDetailApi(String id) async {
  final Response response=await _apiServices.CallDetailProductApi(id);
  DetailModel detailModel=DetailModel.fromJson(response.data);
  return detailModel;
}
}