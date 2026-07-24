import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:prokala_myself/features/comment_feature/model/comment_model.dart';
import 'package:prokala_myself/features/comment_feature/services/comment_repository.dart';
import 'package:prokala_myself/features/public_features/error/error_message_class.dart';

import '../../../public_features/error/error_exception.dart';

part 'comment_event.dart';
part 'comment_state.dart';

class CommentBloc extends Bloc<CommentEvent,CommentState> {
  final CommentRepository commentRepository;
  CommentBloc(this.commentRepository) : super(CommentInitial()) {
    on<ShowCommentEvent>(_showComment);
    on<AddCommentEvent>(_addComment);
  }

  Future<void> _showComment(ShowCommentEvent event, Emitter<CommentState> emit) async {
    emit(ShowCommentLoadingState());
    try{
      CommentModel commentModel=await commentRepository.fetchShowCommentRepository(event.productId);
      emit(ShowCommentCompletedState(commentModel));
    }
    on DioException catch(e){
      emit(ShowCommentErrorState(ErrorMessageClass(ErrorExceptions().fromError(e))));
    }
  }

  Future<void> _addComment(AddCommentEvent event, Emitter<CommentState> emit) async {
    emit(AddCommentLoadingState());
    try{
      final String message=await commentRepository.fetchAddCommentRepository(event.comment,event.pId);
      emit(AddCommentCompletedState(message));
    }
    on DioException catch(e){
      emit(ShowCommentErrorState(ErrorMessageClass(ErrorExceptions().fromError(e))));
    }
  }
}
