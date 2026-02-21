import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/const/theme/colors.dart';
import 'package:prokala_myself/features/intro_features/screens/intro_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String ScreenName = '/splash_Screen';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Navigation() {
    Timer(Duration(seconds: 3), () =>
        Navigator.of(context).pushReplacementNamed(IntroScreen.ScreenName),);
  }
@override
  void initState() {
    super.initState();
 Navigation();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: Center(
        child: FadeInDown(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor:Colors.white,radius: getWidth(context, 0.175),
                child: Image.asset(
                  'assets/images/logo.png',
                  width: getWidth(context, 0.175),
                ),
              ),
              SizedBox(height: 10.sp,),
              Text('pro kala', style: TextStyle(
                  color: Colors.white, fontSize: 30, fontFamily: 'bold'),),
              Text('www.programmingShow.ir', style: TextStyle(
                  color: Colors.white, fontSize: 24, fontFamily: 'normal'),)

            ],
          ),
        ),
      ),);
  }
}
