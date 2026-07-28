import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/responsive.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/const/theme/colors.dart';
import 'package:prokala_myself/features/authication_features/services/auth_repository.dart';
import 'package:prokala_myself/features/authication_features/widget/TextFormFieldMobileWidget.dart';
import 'package:prokala_myself/features/public_features/function/secure_storage.dart';
import 'package:prokala_myself/features/public_features/screens/bottom_nav_bar.dart';
import 'package:prokala_myself/features/public_features/widget/snack_bar_widget.dart';

import '../logic/auth_bloc.dart';

class AuthScreen extends StatefulWidget {
  AuthScreen({super.key});

  static const String ScreenName = '/auth_screen';

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
@override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ClipPath(
            clipper: WaveClipperTwo(),
            child: Container(
              height: getHeight(context, 0.22),
              color: primaryColor,
            ),
          ),
          BlocProvider(
            create: (context) => AuthBloc(AuthRepository()),
            child: BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if(state is AuthErrorState){
      getSnackBarWidget(context,state.errorMessage.errorMsg!, primaryColor);
                }
                if(state is AuthCompletedState){
                  SecureStorage().saveUserToken(state.token);
                  Navigator.pushNamedAndRemoveUntil(context,BottomNavBarScreen.ScreenName,(route) => false,);
                  getSnackBarWidget(context,'با موفقیت وارد شدید', Colors.green);
      
                }
              },
              builder: (context, state) {
                if(state is AuthLoadingState){
                  return CircularProgressIndicator();
                }
                return Auth_screen_widgets(globalKey: _globalKey, controller: _controller);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class Auth_screen_widgets extends StatelessWidget {
  const Auth_screen_widgets({
    super.key,
    required GlobalKey<FormState> globalKey,
    required TextEditingController controller,
  }) : _globalKey = globalKey, _controller = controller;

  final GlobalKey<FormState> _globalKey;
  final TextEditingController _controller;

  @override
  Widget build(BuildContext context) {
    final isDesTop=Responsive.isDesktop(context);
    final isTablet=Responsive.isTablet(context);
    return Center(
      child: Form(
        key: _globalKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            spacing: 10.sp,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                width: getWidth(context, 0.15),
                height: getHeight(context, 0.15),
              ),
              Text(
                'لطفا شماره همراه خود را وارد کنید',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormFieldMobileWidget(
                labelText: 'شماره همراه',
                icon: Icon(Icons.phone_android_outlined),
                textInputAction: TextInputAction.done,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                controller: _controller, minLine: 1, maxLine: 2,
              ),
              SizedBox(width: 30.sp,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(alignment: Alignment.center,
                  fixedSize: isDesTop?Size(
                      getWidth(context, 0.4),
                      getHeight(context, 0.08)):
                  isTablet?Size(
                      getWidth(context, 0.35),
                      getHeight(context, 0.06)):
                  Size(
                      getWidth(context, 0.5),
                      getHeight(context, 0.06))
                ),
                onPressed: () {
                  if(_globalKey.currentState!.validate())
                    {BlocProvider.of<AuthBloc>(context).add(CallAuthEvent(_controller.text));}
                },
                child: Center(
                  child: Text(
                    'احراز هویت',
                    style: TextStyle(
                      fontSize:isDesTop? 10.sp:isTablet?10.sp:14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
