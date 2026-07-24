import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/const/theme/colors.dart';
import 'package:prokala_myself/features/authication_features/logic/auth_bloc.dart';
import 'package:prokala_myself/features/authication_features/services/auth_repository.dart';
import 'package:prokala_myself/features/favorite_features/screen/favorite_screen.dart';
import 'package:prokala_myself/features/intro_features/screens/splash_screen.dart';
import 'package:prokala_myself/features/public_features/logic/change_theme_cubit.dart';
import 'package:prokala_myself/features/public_features/widget/search_widget.dart';
import 'package:prokala_myself/features/public_features/widget/snack_bar_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String screenName = '/profile_screen';

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SearchWidget(),
        SliverList(
          delegate: SliverChildListDelegate.fixed([
            Column(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 18),
                    child: CircleAvatar(
                      radius: 25.sp,
                      backgroundColor: Colors.red.shade100,
                      foregroundColor: primaryColor,
                      child: Icon(Icons.person),
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    'کاربر عزیز',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 50.sp),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushNamed(FavoriteScreen.screenName);
                  },
                  child: ListTile(
                    title: Text(
                      'علاقه مندی ها',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios),
                  ),
                ),
                ListTile(
                  onTap: () {
                    context.read<ChangeThemeCubit>().ChangeTheme();
                  },
                  title: Text(
                    'تغییر تم',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
                ListTile(
                  onTap: () {
                    showModalBottomSheet(
                      backgroundColor: Theme.of(
                        context,
                      ).scaffoldBackgroundColor,
                      useSafeArea: true,
                      context: context,
                      builder: (context) {
                        return AboutUsBottomSheet();
                      },
                    );
                  },
                  title: Text(
                    'درباره ما',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
                ListTile(
                  onTap: () {
                    showModalBottomSheet(
                      backgroundColor: Theme.of(
                        context,
                      ).scaffoldBackgroundColor,
                      useSafeArea: true,
                      context: context,
                      builder: (BuildContext context) {
                        return SizedBox(
                          width: getAllWidth(context),
                          height: getHeight(context, 0.22),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              spacing: 10.sp,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Center(
                                  child: Text(
                                    'خروج از حساب کاربری',
                                    style: TextStyle(
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  'آیا میخواهید از حساب کاربری خارج شوید؟',
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    BlocProvider(
                                      create: (context) =>
                                          AuthBloc(AuthRepository()),
                                      child: BlocConsumer<AuthBloc, AuthState>(
                                        listener: (context, state) {
                                          if (state is AuthErrorState) {
                                            getSnackBarWidget(
                                              context,
                                              state.errorMessage.errorMsg!,
                                              Colors.red,
                                            );
                                            Navigator.pop(context);
                                          }
                                          if (state is LogoutCompletedState) {
                                            getSnackBarWidget(
                                              context,
                                              'با موفقیت خارج شدید',
                                              Colors.green,
                                            );
                                            Navigator.of(
                                              context,
                                            ).pushNamedAndRemoveUntil(
                                              SplashScreen.ScreenName,
                                                  (route) => false,
                                            );
                                          }
                                        },
                                        builder:
                                            (
                                              BuildContext context,
                                              AuthState state,
                                            ) {
                                              if (state is AuthLoadingState) {
                                                return CircularProgressIndicator();
                                              }
                                              return Row(
                                                spacing: 70.sp,
                                                children: [
                                                  ElevatedButton(
                                                    onPressed: () {
                                                      BlocProvider.of<AuthBloc>(
                                                        context,
                                                      ).add(CallLogoutEvent());
                                                    },
                                                    child: Text(
                                                      'خروج از حساب کاربری',
                                                      style: TextStyle(
                                                        fontSize: 18.sp,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),

                                                  ElevatedButton(
                                                    onPressed: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: Text(
                                                      'برگشت',
                                                      style: TextStyle(
                                                        fontSize: 18.sp,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            },
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  title: Row(
                    spacing: 8.sp,
                    children: [
                      Icon(Icons.exit_to_app, color: primaryColor),
                      Text(
                        'خروج از حساب کاربری',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ],
            ),
          ]),
        ),
      ],
    );
  }
}

class AboutUsBottomSheet extends StatelessWidget {
  const AboutUsBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: SizedBox(
        width: getAllWidth(context),
        height: getHeight(context, 0.4),
        child: Column(
          spacing: 10.sp,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'گروه آموزشی پروگرمینگ شو',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            Text(
              'آدرس:مازندران',
              style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.bold),
            ),
            Text(
              'شرکتی فعال و توانمد در زمینه طراحی رابط کاربری با آموزش تضمین ورود به بارار کار',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () {
                final Uri smsLaunchUri = Uri(
                  scheme: 'sms',
                  path: '09381934428',
                  queryParameters: (<String, String>{
                    'body': Uri.encodeComponent('salam'),
                  }),
                );

                launchUrl(smsLaunchUri);
              },
              child: Text(
                '09381934428',
                style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.bold),
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(fixedSize: Size(180.sp, 45.sp)),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'بازگشت',
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
