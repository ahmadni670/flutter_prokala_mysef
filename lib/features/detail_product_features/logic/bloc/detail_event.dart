part of 'detail_bloc.dart';

@immutable
sealed class DetailEvent {}
class CallDetailEvent extends DetailEvent{
  final String id;

  CallDetailEvent(this.id);

}