import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import 'bloc/home_bloc.dart';


class HomeCubit extends Cubit<int> {
  HomeCubit() : super(0);
  int CurrentIndex=0;
  ChangeCurrentIndex(int index){
    emit(CurrentIndex=index);
}

}
