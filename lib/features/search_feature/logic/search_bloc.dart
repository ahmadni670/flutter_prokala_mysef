import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:prokala_myself/features/search_feature/model/search_model.dart';
import 'package:prokala_myself/features/search_feature/services/search_repository.dart';

import '../../public_features/error/error_exception.dart';
import '../../public_features/error/error_message_class.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchRepository searchRepository;

  SearchBloc(this.searchRepository) : super(SearchInitial()) {
    on<CallSearchEvent>(_searchEvent);
  }

  Future<void> _searchEvent(CallSearchEvent event,
      Emitter<SearchState> emit) async {
    emit(SearchLoadingState());
    try {
      final SearchModel searchModel=await searchRepository.fetchSearchApi(event.search);
      print('888888888888');
      emit(SearchCompletedState(searchModel));
      print('9999999999999999999');
    }
    on DioException catch (e) {
      emit(SearchErrorState(ErrorMessageClass(ErrorExceptions().fromError(e))));
    }
  }
}