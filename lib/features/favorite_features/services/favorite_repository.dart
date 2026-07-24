import 'package:dio/dio.dart';
import 'package:prokala_myself/features/favorite_features/model/favorite_model.dart';
import 'package:prokala_myself/features/favorite_features/services/favorite_api_services.dart';
///add to favorite
class FavoriteRepository {
  final FavoriteApiServices favoriteApiServices=FavoriteApiServices();
  Future<bool>addToFavoriteRepository(String id) async {
    final Response response=await favoriteApiServices.callAddToFavoriteApi(id);
    return response.data['boolean'];
  }
///show favorite
Future<FavoriteModel>showFavoriteRepository() async {
    final Response response=await favoriteApiServices.callShowFavoriteApi();
    FavoriteModel favoriteModel=FavoriteModel.fromJson(response.data);
    return favoriteModel;
}
///delete favorite
Future<void>deleteFavoriteRepository(int id) async {
   await favoriteApiServices.callDeleteApi(id);
   print('22222222222222');
}
}

