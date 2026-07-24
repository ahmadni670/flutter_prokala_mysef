import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:prokala_myself/features/favorite_features/model/favorite_model.dart';
import 'package:prokala_myself/features/favorite_features/services/favorite_repository.dart';
import 'package:prokala_myself/features/public_features/error/error_exception.dart';
import 'package:prokala_myself/features/public_features/error/error_message_class.dart';

part 'favorite_event.dart';
part 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final FavoriteRepository favoriteRepository;

  FavoriteBloc(this.favoriteRepository) : super(FavoriteInitial()) {
    on<CallAddToFavoriteEvent>(_addToFavoriteEvent);
    on<CallShowFavoriteEvent>(_showFavoriteEvent);
    on<CallDeleteFavoriteEvent>(_deleteFavoriteEvent);

  }
  FavoriteModel favoriteModel=FavoriteModel();
  ///add to favorite
  Future<void> _addToFavoriteEvent(CallAddToFavoriteEvent event,
      Emitter<FavoriteState> emit) async {
    emit(FavoriteLoadingState());
    try {
      final bool status = await favoriteRepository.addToFavoriteRepository(
          event.id);
      emit(AddToFavoriteCompletedState(status));
    }
    on DioException catch (e) {
      emit(FavoriteErrorState(
          ErrorMessageClass(ErrorExceptions().fromError(e))));
    }
  }

  ///show favorite
  Future<void> _showFavoriteEvent(CallShowFavoriteEvent event,
      Emitter<FavoriteState> emit) async {
    emit(FavoriteLoadingState());
    try {
      favoriteModel = await favoriteRepository
          .showFavoriteRepository();
      emit(ShowFavoriteCompletedState(favoriteModel));
    }
    on DioException catch (e) {
      emit(FavoriteErrorState(
          ErrorMessageClass(ErrorExceptions().fromError(e))));
    }
  }
///delete favorite
  Future<void> _deleteFavoriteEvent(CallDeleteFavoriteEvent event, Emitter<FavoriteState> emit) async {
    emit(FavoriteLoadingState());
    try{
     await favoriteRepository.deleteFavoriteRepository(event.id);
     favoriteModel.favorites!.removeWhere((element) => element.id==event.id,);
     emit(ShowFavoriteCompletedState(favoriteModel));
    }
    on DioException catch (e) {
      emit(FavoriteErrorState(
          ErrorMessageClass(ErrorExceptions().fromError(e))));
    }
  }
}

