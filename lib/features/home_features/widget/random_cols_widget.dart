import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/features/category_feature/screen/all_category_screen.dart';
import 'package:prokala_myself/features/detail_product_features/screens/detail_screen.dart';

import '../../../const/shape/media_query.dart';
import '../../../const/theme/colors.dart';

class RandomColSWidget extends StatelessWidget {
  const RandomColSWidget(
      {super.key, required this.list, required this.title, required this.height, required this.watchAllId, });

  final List<dynamic> list;
  final String? title;
  final int height;
  final String? watchAllId;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8.0, bottom: 8),
          child: Text(
            title!,
            style: TextStyle(
              fontFamily: 'bold',
              fontSize: 17.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          width: getAllWidth(context),
          height: height.sp,
          child: GridView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: list.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            ),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.of(context).pushNamed(DetailScreen.screenName,
                      arguments: {'product_id': list[index].id});
                },
                child: FadeInImage(
                  placeholder: AssetImage('assets/images/logo.png'),
                  placeholderErrorBuilder: (context, error, stackTrace) =>
                      Container(),
                  image: NetworkImage(list[index].image),
                  imageErrorBuilder: (context, error, stackTrace) =>
                      Image.asset('assets/images/logo.png'),
                ),
              );
            },
          ),
        ),
        watchAllId == null ? SizedBox.shrink() : Center(
          child: TextButton(onPressed: () {
            Navigator.of(context).pushNamed(AllCategoryScreen.screenName,arguments:
            {'allCategoryId':watchAllId}
            );
          },
              child: Text('مشاهده همه', style: TextStyle(color: primaryColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold)),
              ),
        ),
      ],
    );
  }
}