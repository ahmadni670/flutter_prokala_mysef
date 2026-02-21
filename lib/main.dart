import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/theme/theme.dart';
import 'package:prokala_myself/features/intro_features/screens/intro_screen.dart';
import 'package:prokala_myself/features/intro_features/screens/splash_screen.dart';
import 'package:prokala_myself/features/intro_features/screens/unknown_route_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        builder: (context, child) =>
            MaterialApp(
              theme: CustomTheme.lightTheme,
                debugShowCheckedModeBanner: false,
                localizationsDelegates: const [
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: const [Locale('fa')],
                initialRoute:IntroScreen.ScreenName,
                routes: {
                  SplashScreen.ScreenName: (context) => SplashScreen(),
                  IntroScreen.ScreenName: (context) => IntroScreen(),
                },
                onUnknownRoute: (settings) =>
                    MaterialPageRoute(
                      builder: (context) => UnknownRouteScreen(),)

  ,

  )

  ,

  );
}}
