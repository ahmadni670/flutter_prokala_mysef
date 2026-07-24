import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:prokala_myself/features/detail_product_features/model/detail_model.dart';
import 'package:prokala_myself/features/detail_product_features/services/detail_repository.dart';
import 'package:prokala_myself/features/public_features/error/error_exception.dart';
import 'package:prokala_myself/features/public_features/error/error_message_class.dart';

part 'detail_event.dart';
part 'detail_state.dart';

class DetailBloc extends Bloc<DetailEvent, DetailState> {
  List<String>detailGallery=[];
  final DetailRepository detailRepository;
  DetailBloc(this.detailRepository) : super(DetailInitial()) {
    on<CallDetailEvent>(_callDetailProduct);
    }
  FutureOr<void> _callDetailProduct(CallDetailEvent event, Emitter<DetailState> emit) async{

  emit(DetailLoadingState());
  try{
    final DetailModel detailModel=await detailRepository.FethDetailApi(event.id);

    emit(DetailCompletedState(detailModel));
    if(detailModel.gallery!=null){
      detailGallery.add(detailModel.product!.image!);
      for(int i=0; i<detailModel.gallery!.length;i++){
        detailGallery.add(detailModel.gallery![i].path!);
      }
    }
  }
  on DioException catch(e){
    emit(DetailErrorState(ErrorMessageClass(ErrorExceptions().fromError(e))));
  }
  }
}
