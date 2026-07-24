part of 'favorite_bloc.dart';

@immutable
sealed class FavoriteState {}
///add to favorite
final class FavoriteInitial extends FavoriteState {}
class FavoriteLoadingState extends FavoriteState{}
class AddToFavoriteCompletedState extends FavoriteState{
  final bool status;
  AddToFavoriteCompletedState(this.status);
}
class FavoriteErrorState extends FavoriteState{
  final ErrorMessageClass errorMessage;
  FavoriteErrorState(this.errorMessage);
}
///show favorite
class ShowFavoriteCompletedState extends FavoriteState{
  final FavoriteModel favoriteModel;
  ShowFavoriteCompletedState(this.favoriteModel);
}
///delete favorite
class DeleteFavoriteCompletedState extends FavoriteState{
  final FavoriteModel favoriteModel;
  DeleteFavoriteCompletedState(this.favoriteModel);
}