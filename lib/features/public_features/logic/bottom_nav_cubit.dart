import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'bottom_nav_state.dart';

class BottomNavCubit extends Cubit<int> {
  int NavIndex=0;

  BottomNavCubit() : super(0);
  void ChangeIndex(int value){
   emit( NavIndex=value);
  }

  }

