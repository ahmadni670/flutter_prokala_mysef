import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../const/shape/border_redius.dart';
import '../../../const/shape/media_query.dart';
import '../model/home_model.dart';

class CategoryBannerWidget extends StatelessWidget {
  const CategoryBannerWidget({super.key, required this.homeModel});

  final HomeModel homeModel;

  @override
  Widget build(BuildContext context) {
    return homeModel.categoryBanner==null? SizedBox.shrink(): Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Container(
        width: getAllWidth(context),
        height: 300.sp,
        child: GridView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: homeModel.categoryBanner!.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20.sp,
            mainAxisSpacing: 20.sp,
            childAspectRatio: 1.5,
          ),
          itemBuilder: (context, index) {
            return ClipRRect(
              borderRadius: getBorderRadiusFunc(20),
              child: FadeInImage(
                placeholder: AssetImage('assets/images/logo.png'),
                placeholderErrorBuilder: (context, error, stackTrace) =>
                    Container(),

                image: NetworkImage(homeModel.categoryBanner![index].image!),
                imageErrorBuilder: (context, error, stackTrace) =>
                    Image.asset('assets/images/logo.png'),
              ),
            );
          },
        ),
      ),
    );
  }
}
