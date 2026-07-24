import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:prokala_myself/features/authication_features/services/auth_repository.dart';
import 'package:prokala_myself/features/public_features/error/error_exception.dart';
import 'package:prokala_myself/features/public_features/error/error_message_class.dart';
import 'package:prokala_myself/features/public_features/function/secure_storage.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  AuthBloc(this.authRepository) : super(AuthInitial()) {
    on<CallAuthEvent>(_callAuth) ;
    on<CallLogoutEvent>(_callLogout) ;
  }
///entry
  Future<void> _callAuth(CallAuthEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    try{
      final String? token=await authRepository.fetchAuthApi(event.phoneNumber);
      emit(AuthCompletedState(token!));

    } on DioException catch (e){
      emit(AuthErrorState(ErrorMessageClass(ErrorExceptions().fromError(e))));
    }
  }
  ///logout
  Future<void> _callLogout(CallLogoutEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    try{
     await authRepository.fetchLogoutApi();
     await SecureStorage().deleteUserToken();
      emit(LogoutCompletedState());
    }
    on DioException catch (e){
      emit(AuthErrorState(ErrorMessageClass(ErrorExceptions().fromError(e))));
    }
  }
}

