part of 'cart_bloc.dart';

@immutable
sealed class CartState {}

final class CartInitial extends CartState {}
class CartLoadingState extends CartState{}
class CartCompletedState extends CartState{}
class CartErrorState extends CartState{
  final ErrorMessageClass errorMessage;
  CartErrorState(this.errorMessage);
}


class ShowCartCompletedState extends CartState{
  final CartModel cartModel;
  ShowCartCompletedState(this.cartModel);
}
class ChangeCartCountCompletedState extends CartState{
  final String totalPrice;
  ChangeCartCountCompletedState(this.totalPrice);
}
class DeleteItemCompletedState extends CartState{}
