import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/const/theme/colors.dart';
import 'package:prokala_myself/features/home_features/screens/home_screen.dart';
import 'package:prokala_myself/features/intro_features/screens/intro_screen.dart';
import 'package:prokala_myself/features/public_features/screens/bottom_nav_bar.dart';

import '../../../const/responsive.dart';
import '../pref/shared_pref.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String ScreenName = '/splash_Screen';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Navigation() {
    Timer(Duration(seconds: 2), () async {
      if (await SharedPref().getIntroStatus()) {
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(BottomNavBarScreen.ScreenName, (route) => false);
      } else {
        Navigator.of(context).pushReplacementNamed(IntroScreen.ScreenName);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    Navigation();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isTablet = Responsive.isTablet(context);
    return Scaffold(
      backgroundColor: primaryColor,
      body: Center(
        child: FadeInDown(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: Colors.white,
                radius: isDesktop
                    ? getWidth(context, 0.06)
                    :isTablet?getWidth(context, 0.09):
                getWidth(context, 0.175),
                child: Image.asset(
                  'assets/images/logo.png',
                  width: isDesktop
                      ? getWidth(context, 0.06)
                      :isTablet?getWidth(context, 0.09):
                  getWidth(context, 0.175),
                ),
              ),
              SizedBox(height: 10.sp),
              Text(
                'pro kala',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isDesktop ? 11.sp :isTablet?12.sp: 17.sp,
                  fontFamily: 'bold',
                ),
              ),
              Text(
                'www.programmingShow.ir',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isDesktop ? 8.sp :isTablet?12.sp: 17.sp,
                  fontFamily: 'normal',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
