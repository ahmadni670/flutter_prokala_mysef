import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/shape.dart';
import 'package:prokala_myself/features/comment_feature/screen/show_comment_screen.dart';

import '../../../const/responsive.dart';
import '../../../const/shape/media_query.dart';
import '../../../const/theme/colors.dart';
import '../model/detail_model.dart';
import 'carrousel_widget.dart';

class BodySectionWidget extends StatelessWidget {
  const BodySectionWidget({
    super.key,
    required this.helper,
    required this.carrousel,
  });

  final DetailModel helper;
  final List<String> carrousel;

  @override
  Widget build(BuildContext context) {
    final isMobile=Responsive.isMobile(context);
    final isDesktop=Responsive.isDesktop(context);
    final isTablet=Responsive.isTablet(context);
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: getAllWidth(context),
              height:isMobile? getHeight(context, 0.3):getHeight(context, 0.37),
              child: carrousel.isEmpty
                  ? Image.network(helper.product!.image!,

                fit: BoxFit.contain,)
                  : CarroselWidget(carouselHelper: carrousel),
            ),

            Text(
              helper.product!.title!,
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            Text(
              helper.product!.enName!,
              style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.bold),
            ),
            ExpandableText(
              helper.product!.productBody!,
              expandText: 'بیشتر',
              collapseText: 'بستن',
              maxLines: 4,
              linkColor: primaryColor,
              style: TextStyle(fontSize: 15.sp),
            ),
            SizedBox(height: 7.h),
            helper.userComment!.isEmpty?SizedBox.shrink()
           : GestureDetector(
              onTap: (){
                Navigator.of(context).pushNamed(ShowCommentScreen.screenName,arguments: {'product_id':helper.product!.id!});
              },
             child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'دیدگاه های شما',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            ' تعداد دیدگاه   ',
                            style: TextStyle(
                              fontSize: 17.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          Text(
                            helper.userComment!.length.toString(),
                            style: TextStyle(
                              fontSize: 17.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  SizedBox(
                    width: getAllWidth(context),
                    height: getHeight(context, 0.2),
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: helper.userComment!.length,
                      itemBuilder: (context, index) {
                        return Card(
                          shape: getShapeFunc(10),
                          child: Column(
                            spacing: 5.h,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(helper.userComment![index].fullName!,style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight.bold,
                              ),),
                              Text(helper.userComment![index].comment!,style: TextStyle(
                                fontSize: 16.sp,
                              ),),
                              Text(helper.userComment![index].date!,style: TextStyle(
                                fontSize: 14.sp,
                              ),)
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
           ),

            SizedBox(height: 15.sp),
            GestureDetector(
              onTap: (){
                Navigator.of(context).pushNamed(ShowCommentScreen.screenName,arguments: {'product_id':helper.product!.id!});
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'نظر خود را  یادداشت کنید',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(onPressed: () {}, icon: Icon(Icons.arrow_forward)),
                ],
              ),
            ),
            SizedBox(height: 20.sp),
          ],
        ),
      ),
    );
  }
}
