import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:prokala_myself/features/public_features/function/secure_storage.dart';

part 'token_check_state.dart';

class TokenCheckCubit extends Cubit<TokenCheckState> {
  TokenCheckCubit() : super(TokenCheckInitial());
  TokenCheck() async {
    final status=await SecureStorage().getUserToken();
    if(status!=null){
      emit(TokenCheckIsLog());
    }
    else{emit(TokenCheckIsNotLog());}
}
}
