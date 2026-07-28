import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';

import '../../../const/responsive.dart';
import '../model/home_model.dart';

class TwoBannerWidget extends StatelessWidget {
  const TwoBannerWidget({super.key, required this.homeModel});

  final HomeModel homeModel;

  @override
  Widget build(BuildContext context) {
    final isMobile=Responsive.isMobile(context);
    final isDesktop=Responsive.isDesktop(context);
    final isTablet=Responsive.isTablet(context);
    return ListView.builder(
      itemCount: homeModel.twoBanner?.length,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,

      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10.sp),
            child: SizedBox(
              width: getAllWidth(context),
              height: isMobile?110.h:isDesktop? 120.h:100.h,
              child: FadeInImage(
                placeholder: AssetImage('assets/images/logo.png'),
                placeholderErrorBuilder: (context, error, stackTrace) =>
                    Container(),
                placeholderFit: BoxFit.contain,
                image: NetworkImage(homeModel.twoBanner![index].image!),
                imageErrorBuilder: (context, error, stackTrace) =>
                    Image.asset('assets/images/logo.png'),
              ),
            ),
          ),
        );
      },);
  }
}