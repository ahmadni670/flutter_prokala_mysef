part of 'favorite_bloc.dart';

@immutable
sealed class FavoriteEvent {}
///add to favorite
class CallAddToFavoriteEvent extends FavoriteEvent {
  final String id;
  CallAddToFavoriteEvent(this.id);
}
///show favorite
class CallShowFavoriteEvent extends FavoriteEvent{}
///delete favorite
class CallDeleteFavoriteEvent extends FavoriteEvent{
  final int id;
  CallDeleteFavoriteEvent(this.id);
}