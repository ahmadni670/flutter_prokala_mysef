import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prokala_myself/features/authication_features/screens/auth_screen.dart';
import 'package:prokala_myself/features/profile_feature/screen/profile_screen.dart';
import 'package:prokala_myself/features/public_features/logic/token_check_cubit.dart';

class CheckProfileScreen extends StatelessWidget {
  const CheckProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TokenCheckCubit,TokenCheckState>(
      builder: (context, state) {
        if(state is TokenCheckIsLog){return ProfileScreen();}
        return AuthScreen();
      },
    );
  }
}
