part of 'detail_bloc.dart';

@immutable
sealed class DetailState {}

final class DetailInitial extends DetailState {}
final class DetailLoadingState extends DetailState {}
final class DetailCompletedState extends DetailState {
  final DetailModel detailModel;

  DetailCompletedState(this.detailModel);
}
final class DetailErrorState extends DetailState {
  final ErrorMessageClass errorMessage;
  DetailErrorState(this.errorMessage);
}
