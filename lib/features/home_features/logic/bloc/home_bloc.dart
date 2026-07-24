import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:prokala_myself/features/home_features/model/home_model.dart';
import 'package:prokala_myself/features/home_features/services/home_repository.dart';
import 'package:prokala_myself/features/public_features/error/error_exception.dart';
import 'package:prokala_myself/features/public_features/error/error_message_class.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository homeRepository;
  HomeBloc(this.homeRepository) : super(HomeInitial()) {
    on<CallHomeEvent>(_callHomeApi);
  }
  _callHomeApi(CallHomeEvent event,Emitter<HomeState>emit)async{
    emit(HomeLoadingState());
    try{
      HomeModel homeModel=await homeRepository.CallIndexApi();
      emit(HomeCompletedState(homeModel));
    }
    on DioException catch(e){
      emit(HomeErrorState(ErrorMessageClass(ErrorExceptions().fromError(e))));
    }


  }
}
