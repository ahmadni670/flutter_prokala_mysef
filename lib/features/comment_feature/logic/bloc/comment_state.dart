part of 'comment_bloc.dart';

@immutable
sealed class CommentState {}
final class CommentInitial extends CommentState {}
///show all comments
class ShowCommentLoadingState extends CommentState{}
class ShowCommentCompletedState extends CommentState{
  final CommentModel commentModel;
  ShowCommentCompletedState(this.commentModel);
}
class ShowCommentErrorState extends CommentState{
  final ErrorMessageClass errorMessage;
  ShowCommentErrorState(this.errorMessage);
}
///add comment
class AddCommentLoadingState extends CommentState{}
class AddCommentCompletedState extends CommentState{
  final String message;
  AddCommentCompletedState(this.message);
}
class AddCommentErrorState extends CommentState{
  final ErrorMessageClass errorMessage;
  AddCommentErrorState(this.errorMessage);
}