import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../const/responsive.dart';

class EmptyWidget extends StatelessWidget {
  const EmptyWidget({
    super.key, required this.text,
  });
final String text;
  @override
  Widget build(BuildContext context) {
    final isMobile=Responsive.isMobile(context);
    final isDesktop=Responsive.isDesktop(context);
    final isTablet=Responsive.isTablet(context);

    return Center(
      child: Column(spacing: 20.h,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/empty_box.png',
            width: isMobile?300.w:isTablet?320.w:330.w,
            height: isMobile?300.h:isTablet?320.h:330.h,
            fit: BoxFit.contain,),
          Text(
            text,
            style: TextStyle(
              fontSize:isDesktop?13.sp:isTablet?15.sp: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}