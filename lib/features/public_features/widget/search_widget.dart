import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/features/search_feature/screen/search_screen.dart';

import '../../../const/responsive.dart';
import '../../../const/theme/colors.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop=Responsive.isDesktop(context);
    final isTablet=Responsive.isTablet(context);
    return SliverAppBar(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      forceElevated: true,
      backgroundColor: Theme
          .of(context)
          .scaffoldBackgroundColor,
      toolbarHeight:isDesktop ? 60 :isTablet? 65: 60,
      flexibleSpace: GestureDetector(
        onTap: (){
          Navigator.of(context).pushNamed(SearchScreen.screenName);
        },
        child: Row(
          spacing: 8.sp,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 5),
              child: Icon(Icons.search),
            ),
            Row(
              children: [
                Text(
                  'جست و جو در ',
                  style: TextStyle(fontSize:isDesktop? 11.sp:isTablet?13.sp:15.sp, fontFamily: 'bold'),
                ),
                Text(
                  'پروکالا',
                  style: TextStyle(
                    fontSize:isDesktop? 11.sp:isTablet?13.sp:15.sp,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
