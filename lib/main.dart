import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/theme/theme.dart';
import 'package:prokala_myself/features/authication_features/logic/auth_bloc.dart';
import 'package:prokala_myself/features/authication_features/services/auth_repository.dart';
import 'package:prokala_myself/features/category_feature/logic/category_bloc.dart';
import 'package:prokala_myself/features/category_feature/services/category_repository.dart';
import 'package:prokala_myself/features/home_features/logic/bloc/home_bloc.dart';
import 'package:prokala_myself/features/home_features/services/home_repository.dart';
import 'package:prokala_myself/features/intro_features/logic/intro_cubit.dart';
import 'package:prokala_myself/features/intro_features/screens/intro_screen.dart';
import 'package:prokala_myself/features/intro_features/screens/splash_screen.dart';
import 'package:prokala_myself/features/intro_features/screens/unknown_route_screen.dart';
import 'package:prokala_myself/features/public_features/logic/bottom_nav_cubit.dart';
import 'package:prokala_myself/features/public_features/logic/token_check_cubit.dart';

import 'features/authication_features/screens/auth_screen.dart';
import 'features/cart_feature/screen/cart_screen.dart';
import 'features/category_feature/screen/all_category_screen.dart';
import 'features/category_feature/screen/category_screen.dart';
import 'features/comment_feature/screen/add_comment_screen.dart';
import 'features/comment_feature/screen/show_comment_screen.dart';
import 'features/detail_product_features/screens/detail_screen.dart';
import 'features/favorite_features/screen/favorite_screen.dart';
import 'features/home_features/logic/home_cubit.dart';
import 'features/home_features/screens/home_screen.dart';
import 'features/profile_feature/screen/profile_screen.dart';
import 'features/public_features/logic/change_theme_cubit.dart';
import 'features/public_features/screens/bottom_nav_bar.dart';
import 'features/search_feature/screen/search_screen.dart';

void main() {
  HttpOverrides.global = MyHttpOverrides();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      builder: (context, child) =>
          MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => IntroCubit()),
              BlocProvider(create: (context) => TokenCheckCubit()),
              BlocProvider(create: (context) => BottomNavCubit()),
              BlocProvider(create: (context) => ChangeThemeCubit()),
              BlocProvider(create: (context) => HomeBloc(HomeRepository())),
              BlocProvider(
                  create: (context) => CategoryBloc(CategoryRepository())),
              BlocProvider(create: (context) => AuthBloc(AuthRepository()),)
            ],
            child: BlocBuilder<ChangeThemeCubit, ThemeData>(
              builder: (context, state) {
                return MaterialApp(
                  theme: context
                      .read<ChangeThemeCubit>()
                      .customTheme == CustomTheme.lightTheme ? CustomTheme
                      .lightTheme:CustomTheme.darkTheme,
                  debugShowCheckedModeBanner: false,
                  localizationsDelegates: const [
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  supportedLocales: const [Locale('fa')],
                  initialRoute: BottomNavBarScreen.ScreenName,
                  routes: {
                    SplashScreen.ScreenName: (context) => SplashScreen(),
                    IntroScreen.ScreenName: (context) => IntroScreen(),
                    BottomNavBarScreen.ScreenName: (context) =>
                        BottomNavBarScreen(),
                    HomeScreen.ScreenName: (context) => HomeScreen(),
                    CategoryScreen.ScreenName: (context) => CategoryScreen(),
                    AuthScreen.ScreenName: (context) => AuthScreen(),
                    DetailScreen.screenName: (context) => DetailScreen(),
                    CartScreen.screenName: (context) => CartScreen(),
                    ShowCommentScreen.screenName: (context) =>
                        ShowCommentScreen(),
                    AddCommentScreen.screenName: (context) =>
                        AddCommentScreen(),
                    AllCategoryScreen.screenName: (context) =>
                        AllCategoryScreen(),
                    SearchScreen.screenName: (context) => SearchScreen(),
                    ProfileScreen.screenName: (context) => ProfileScreen(),
                    FavoriteScreen.screenName: (context) => FavoriteScreen(),
                  },
                  onUnknownRoute: (settings) =>
                      MaterialPageRoute(
                          builder: (context) => UnknownRouteScreen()),
                );
              },
            ),
          ),
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
