import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prokala_myself/features/authication_features/screens/auth_screen.dart';
import 'package:prokala_myself/features/cart_feature/screen/cart_screen.dart';
import 'package:prokala_myself/features/public_features/logic/token_check_cubit.dart';

class CheckCart extends StatelessWidget {
  const CheckCart({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TokenCheckCubit, TokenCheckState>(
      builder: (context, state) {
        if (state is TokenCheckIsLog) {
          return CartScreen();
        } else {
          return AuthScreen();
        }
      },
    );
  }
}
