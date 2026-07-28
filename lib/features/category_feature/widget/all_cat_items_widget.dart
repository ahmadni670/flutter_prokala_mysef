import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../const/responsive.dart';
import '../../detail_product_features/model/detail_model.dart' hide Product;
import '../../detail_product_features/screens/detail_screen.dart';
import 'package:prokala_myself/features/category_feature/model/all_category_model.dart';
import 'package:prokala_myself/features/detail_product_features/screens/detail_screen.dart';
class AllCatItemsWidget extends StatelessWidget {
  const AllCatItemsWidget({super.key, required this.allCatHelper});
  final List<Product> allCatHelper;

  @override
  Widget build(BuildContext context) {
    final isMobile=Responsive.isMobile(context);
    final isDesktop=Responsive.isDesktop(context);
    final isTablet=Responsive.isTablet(context);
    return ListView.separated(
      itemCount: allCatHelper.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: GestureDetector(
            onTap: () {
              Navigator.of(context).pushNamed(
                DetailScreen.screenName,
                arguments: {
                  'product_id': allCatHelper[index].productId
                      .toString(),
                },
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SizedBox(
                        width:isMobile? 80.w:isTablet?120.w:130.w,
                        height: isMobile?80.h:isTablet?120.h:130.h,
                        child: FadeInImage(

                          placeholder: AssetImage(
                            'assets/images/logo.png',
                          ),
                          placeholderErrorBuilder:
                              (context, error, stackTrace) =>
                              Container(),
                          image: NetworkImage(
                            allCatHelper[index].productImage!,
                          ),
                          imageErrorBuilder:
                              (context, error, stackTrace) =>
                              Image.asset(
                                'assets/images/logo.png',
                              ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            allCatHelper[index]
                                .productTitle!
                                .length <
                                20
                                ? allCatHelper[index]
                                .productTitle!
                                : allCatHelper[index]
                                .productTitle!
                                .substring(0, 18),
                            style: TextStyle(
                              fontSize:isDesktop?12.sp:isTablet?15.sp: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            allCatHelper[index].productPrice!,
                            style: TextStyle(
                              fontSize:isDesktop?12.sp:isTablet?15.sp: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
      separatorBuilder: (context, index) => Divider(),
    );
  }
}