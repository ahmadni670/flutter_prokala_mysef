import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'detail_state_cubit.dart';

class DetailCubit extends Cubit<int> {
  DetailCubit() : super(0);
  int currentIndex=0;
  ChangeIndex(int index){
    emit(currentIndex=index);
  }
}
