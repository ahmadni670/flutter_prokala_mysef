import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/theme/theme.dart';
import 'package:prokala_myself/features/detail_product_features/screens/detail_screen.dart';
import 'package:prokala_myself/features/public_features/logic/change_theme_cubit.dart';

import '../../../const/responsive.dart';
import '../../../const/shape/border_redius.dart';
import '../../../const/shape/media_query.dart';
import '../../../const/theme/colors.dart';
import '../../public_features/function/number_to_three.dart';
import '../model/home_model.dart';

class AmazingsWidget extends StatelessWidget {
  const AmazingsWidget({super.key, required this.homeModel});

  final HomeModel homeModel;

  @override
  Widget build(BuildContext context) {
    final isMobile=Responsive.isMobile(context);
    final isDesktop=Responsive.isDesktop(context);
    final isTablet=Responsive.isTablet(context);
    return Container(
      decoration: BoxDecoration(color: primaryColor),
      width: getAllWidth(context),
      height:isMobile? getHeight(context, 0.28): getHeight(context, 0.41),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            Container(
              margin: EdgeInsets.symmetric(horizontal: getWidth(context, 0.04)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'پیشنهادهای ویژه',
                    style: TextStyle(
                      fontSize:isDesktop?13.sp: 18.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'bold',
                      color: Theme
                          .of(context)
                          .scaffoldBackgroundColor,
                    ),
                  ),
                  Image.asset(
                    'assets/images/amazing/amazing_box.png',
                    width:isMobile? getWidth(context, 0.27):isDesktop?getWidth(context, 0.15):
                    getWidth(context, 0.20)
                    // height: getHeight(context, 0.7),
                  ),
                ],
              ),
            ),

            ListView.builder(
              itemCount: homeModel.amazings!.length,
              scrollDirection: Axis.horizontal,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final helperAmazing = homeModel.amazings![index];
                return homeModel.amazings == null
                    ? SizedBox.shrink()
                    : GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushNamed(DetailScreen.screenName,
                      arguments: {
                        'product_id':
                        helperAmazing.id.toString()
                      },
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.all(getWidth(context, 0.02)),
                    padding: EdgeInsets.all(getWidth(context, 0.02)),
                    width: getWidth(context, 0.375),
                    height: getHeight(context, 0.20),
                    decoration: BoxDecoration(
                      borderRadius: getBorderRadiusFunc(5),
                      color: Theme.of(context).scaffoldBackgroundColor,
                    ),
                    child: Column(
                      children: [
                        FadeInImage(
                          placeholder: AssetImage(
                            'assets/images/logo.png',

                          ),
                          // height: getHeight(context, 0.4),
                          placeholderErrorBuilder:
                              (context, error, stackTrace) => Container(),
                          image: NetworkImage(helperAmazing.image!),
                          width: getWidth(context, 0.22),
                          height: getWidth(context, 0.22),
                          fit: BoxFit.cover,
                      placeholderFit: BoxFit.contain,
                          imageErrorBuilder:
                              (context, error, stackTrace) =>Container()
                              // Image.asset('assets/images/logo.png'),
                        ),
                        Expanded(
                          child: Text(
                            helperAmazing.title!,
                            style: TextStyle(
                              fontFamily: 'bold',
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                          ),
                        ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              CircleAvatar(
                                backgroundColor: primaryColor,
                                child: Text(
                                  helperAmazing.percent!.toString(),
                                ),
                              ),
                              Column(
                                children: [
                                  Text(
                                    getFormatPrice(
                                      helperAmazing.defaultPrice!,
                                    ),
                                    style: TextStyle(
                                      fontFamily: 'bold',
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      decoration:
                                      TextDecoration.lineThrough,
                                      decorationThickness: 2,
                                    ),
                                  ),
                                  Text(
                                    getFormatPrice(
                                      helperAmazing.percentPrice!
                                          .toString(),
                                    ),
                                    style: TextStyle(
                                      fontFamily: 'bold',
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
