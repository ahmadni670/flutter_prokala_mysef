import 'package:dio/dio.dart';
import 'package:prokala_myself/const/connection.dart';
import 'package:prokala_myself/features/public_features/function/secure_storage.dart';

class CommentApiServices {
  final Dio _dio = Dio();

  ///show all comments
  Future<Response> callShowCommentApi(String productId) async {

    Response response = await _dio.get('$apiUrl/comment/product/$productId');

    print('$apiUrl/comment/product/$productId');
    return response;
  }

  ///add comment
  Future<Response> callAddCommentApi(String pId, String comment) async {
    final token = await SecureStorage().getUserToken();
    Response response = await _dio.post(
      '$apiUrl/save-comment',
      queryParameters: {
        'token': token,
        'comment': comment,
        'type': 'product',
        'pid': pId,
      },

    );
    return response;
  }
}
