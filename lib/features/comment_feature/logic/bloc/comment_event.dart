part of 'comment_bloc.dart';

@immutable
sealed class CommentEvent {}
///show all comments
class ShowCommentEvent extends CommentEvent{
  final String productId;
  ShowCommentEvent(this.productId);
}
///add comment
class AddCommentEvent extends CommentEvent{
  final String comment;
  final String pId;
  AddCommentEvent(this.comment, this.pId);
}