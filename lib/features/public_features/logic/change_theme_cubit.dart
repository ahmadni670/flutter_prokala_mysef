import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:prokala_myself/const/theme/theme.dart';

part 'change_theme_state.dart';

class ChangeThemeCubit extends Cubit<ThemeData> {
  ChangeThemeCubit() : super(ThemeData.light());
  ThemeData customTheme=CustomTheme.lightTheme;
  ChangeTheme(){
    if (customTheme==CustomTheme.lightTheme){
     emit(customTheme=CustomTheme.darkTheme);
    }
    else{emit(customTheme=CustomTheme.lightTheme);}
  }
}
