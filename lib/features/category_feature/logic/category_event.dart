part of 'category_bloc.dart';

@immutable
abstract class CategoryEvent {}
class CallCategoryEvent extends CategoryEvent{}
class CallAllCategoryEvent extends CategoryEvent{
  final String id;
  CallAllCategoryEvent( this.id);
}
