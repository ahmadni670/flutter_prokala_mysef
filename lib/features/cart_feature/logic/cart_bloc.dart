import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:prokala_myself/features/cart_feature/model/cart_model.dart';
import 'package:prokala_myself/features/cart_feature/services/cart_repository.dart';
import 'package:prokala_myself/features/public_features/error/error_message_class.dart';

import '../../public_features/error/error_exception.dart';

part 'cart_event.dart';

part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository cartRepository;
  CartModel cartModel = CartModel();
  String totalPrice='';
  CartBloc(this.cartRepository) : super(CartInitial())  {
    on<AddToCartEvent>(_addToCart);
    on<ShowCartEvent>(_showCart);
    on<ChangeCartCountEvent>(_changeCartCount);
    on<DeleteItemEvent> (_deleteItem);
  }
  ///Add to cart
  FutureOr<void> _addToCart(AddToCartEvent event, Emitter<CartState> emit) {
    emit(CartLoadingState());
    try {
      cartRepository.addToCartRepository(event.id);
      emit(CartCompletedState());
    }
    on DioException catch (e) {
      emit(CartErrorState(ErrorMessageClass(ErrorExceptions().fromError(e))));
    }
  }

  ///Show cart
  Future<void> _showCart(ShowCartEvent event, Emitter<CartState> emit) async {
    emit(CartLoadingState());
    try {
cartModel=await cartRepository.showCartRepository();
      emit(ShowCartCompletedState(cartModel));
    }
    on DioException catch (e) {
      emit(CartErrorState(ErrorMessageClass(ErrorExceptions().fromError(e))));
    }
  }
  ///Change cart count
  Future<void> _changeCartCount(ChangeCartCountEvent event,
      Emitter<CartState> emit) async {
    emit(CartLoadingState());
///changing count locally
    Cart currentCartItem=cartModel.cart!.firstWhere((element) => element.cartId==int.parse(event.cartId));
    try {
        totalPrice = await cartRepository.changeCartCountRepository(
          pId: event.productId, cartId: event.cartId, newCount: event.count);
      currentCartItem.count=int.parse(event.count);
      emit(ChangeCartCountCompletedState(totalPrice));
      emit(ShowCartCompletedState(cartModel));
    }
    on DioException catch (e) {
      emit(CartErrorState(ErrorMessageClass(ErrorExceptions().fromError(e))));
    }
  }
///Delete Item
  FutureOr<void> _deleteItem(DeleteItemEvent event, Emitter<CartState> emit) {
    emit(CartLoadingState());
    final Cart currentCartItem=cartModel.cart!.firstWhere((element) =>element.cartId==int.parse(event.cartId));
    try{
      cartRepository.deleteItemRepository(event.cartId);
      cartModel.cart!.removeWhere((element) => element.cartId==int.parse(event.cartId));
final price=(currentCartItem.productPrice)!+(currentCartItem.deliveryPrice!);
      cartModel.cartTotal=((cartModel.cartTotal)!-price);
      emit(DeleteItemCompletedState());
      emit(ShowCartCompletedState(cartModel));
    }
    on DioException catch (e) {
      emit(CartErrorState(ErrorMessageClass(ErrorExceptions().fromError(e))));
    }
  }

}
