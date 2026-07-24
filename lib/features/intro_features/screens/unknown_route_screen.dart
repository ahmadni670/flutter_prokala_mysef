import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';

import '../../../const/responsive.dart';

class UnknownRouteScreen extends StatelessWidget {
  const UnknownRouteScreen({super.key});

  // static const String ScreenName='/unknown_route_screen';
  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 10.sp,
          children: [
            Image.asset('assets/images/dontknow.png',width:isDesktop? getWidth(context, 0.4): getWidth(context, 0.8)),
            Text('صفحه مورد نظر یافت نشد', style: TextStyle(fontSize:isDesktop? 16.sp:22.sp)),
          ],
        ),
      ),
    );
  }
}
