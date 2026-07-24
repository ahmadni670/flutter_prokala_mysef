import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../const/shape/border_redius.dart';
import '../../../const/shape/media_query.dart';
import '../model/home_model.dart';

class BrandsWidget extends StatelessWidget {
  const BrandsWidget({super.key, required this.homeModel});

  final HomeModel homeModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: SizedBox(
        width: getAllWidth(context),
        height: 180,
        child: GridView.builder(
          itemCount: homeModel.brands!.length,
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 45,
            mainAxisSpacing: 25,
          ),
          itemBuilder: (context, index) {
            return  homeModel.brands==null? SizedBox.shrink(): Container(
              decoration: ShapeDecoration(
                shape: ContinuousRectangleBorder(
                  borderRadius: getBorderRadiusFunc(40.sp),
                ),
                color: Theme
                    .of(context)
                    .scaffoldBackgroundColor,
                shadows: [
                  BoxShadow(
                    color: Theme
                        .of(context)
                        .shadowColor,
                    blurRadius: 25,
                    spreadRadius: 5,
                    offset: Offset(0.1, 0.1),
                  ),
                ],
              ),
              child: FadeInImage(
                placeholder: AssetImage('assets/images/logo.png'),
                placeholderErrorBuilder: (context, error, stackTrace) =>
                    Container(),
                image: NetworkImage(homeModel.brands![index].image!),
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
