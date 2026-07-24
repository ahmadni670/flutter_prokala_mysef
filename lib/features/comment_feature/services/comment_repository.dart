import 'package:dio/dio.dart';
import 'package:prokala_myself/features/comment_feature/model/comment_model.dart';
import 'package:prokala_myself/features/comment_feature/services/comment_api_serices.dart';

class CommentRepository {
  CommentApiServices commentApiServices=CommentApiServices();
  ///show all comments
  Future<CommentModel>fetchShowCommentRepository(String productId) async {
    Response response=await commentApiServices.callShowCommentApi(productId);
    CommentModel commentModel=CommentModel.fromJson(response.data);

    return commentModel;
  }
  ///add comment
  Future<String>fetchAddCommentRepository(String comment, String pId) async {
    final Response<dynamic> response=await commentApiServices.callAddCommentApi(pId, comment);
    return response.data['msg'];

  }
}