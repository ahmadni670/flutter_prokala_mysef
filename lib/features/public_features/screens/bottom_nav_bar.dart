import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prokala_myself/const/theme/colors.dart';
import 'package:prokala_myself/features/authication_features/screens/auth_screen.dart';
import 'package:prokala_myself/features/cart_feature/check_cart.dart';
import 'package:prokala_myself/features/category_feature/screen/category_screen.dart';
import 'package:prokala_myself/features/home_features/screens/home_screen.dart';
import 'package:prokala_myself/features/profile_feature/screen/check_profile_screen.dart';
import 'package:prokala_myself/features/public_features/logic/token_check_cubit.dart';

import '../logic/bottom_nav_cubit.dart';

class BottomNavBarScreen extends StatefulWidget {
  const BottomNavBarScreen({super.key});

  static const String ScreenName = '/bottom_nav_bar';

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  List<Widget> BottomNavScreens = [
    HomeScreen(),
    CategoryScreen(),
    CheckCart(),
    CheckProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    BlocProvider.of<TokenCheckCubit>(context).TokenCheck();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomNavCubit, int>(
      builder: (context, state) {
        return SafeArea(
          child: Scaffold(
            bottomNavigationBar: BottomNavigationBar(
              onTap: (value) {
                BlocProvider.of<BottomNavCubit>(context).ChangeIndex(value);
              },
              showUnselectedLabels: true,
              type: BottomNavigationBarType.fixed,
              showSelectedLabels: true,
              unselectedItemColor: iconColor,
              selectedItemColor: primaryColor,
              selectedLabelStyle: TextStyle(
                fontFamily: 'bold',
                fontWeight: FontWeight.bold,
              ),
              unselectedLabelStyle: TextStyle(
                fontFamily: 'bold',
                fontWeight: FontWeight.bold,
              ),
              currentIndex: BlocProvider.of<BottomNavCubit>(context).NavIndex,
              items: [
                BottomNavigationBarItem(
                  icon: BlocProvider.of<BottomNavCubit>(context).NavIndex == 0
                      ? Icon(Icons.home)
                      : Icon(Icons.home_outlined),
                  label: 'صفحه اصلی',
                ),
                BottomNavigationBarItem(
                  icon: BlocProvider.of<BottomNavCubit>(context).NavIndex == 1
                      ? Icon(Icons.category)
                      : Icon(Icons.category_outlined),
                  label: 'دسته ها',
                ),
                BottomNavigationBarItem(
                  icon: BlocProvider.of<BottomNavCubit>(context).NavIndex == 2
                      ? Icon(Icons.shopping_cart)
                      : Icon(Icons.shopping_cart_outlined),
                  label: 'سبد خرید',
                ),
                BottomNavigationBarItem(
                  icon: BlocProvider.of<BottomNavCubit>(context).NavIndex == 3
                      ? Icon(Icons.person)
                      : Icon(Icons.person_outlined),
                  label: 'پروفایل',
                ),
              ],
            ),
            body: BottomNavScreens.elementAt(
              BlocProvider.of<BottomNavCubit>(context).NavIndex,
            ),
          ),
        );
      },
    );
  }
}
