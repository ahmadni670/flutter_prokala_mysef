part of 'cart_bloc.dart';

@immutable
sealed class CartEvent {}
class AddToCartEvent extends CartEvent{
  final String id;
  AddToCartEvent(this.id);
}
class ShowCartEvent extends CartEvent{}
class ChangeCartCountEvent extends CartEvent{
  final String productId;
  final String cartId;
  final String count;
  ChangeCartCountEvent(this.productId, this.cartId, this.count);
}
class DeleteItemEvent extends CartEvent{
  final String cartId;
  DeleteItemEvent(this.cartId);
}