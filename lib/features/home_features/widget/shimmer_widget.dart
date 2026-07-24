import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../const/shape/border_redius.dart';
import '../../../const/shape/media_query.dart';
import '../screens/home_screen.dart';

class ShimmerWidget extends StatelessWidget {
  const ShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Container(
              width: getWidth(context, 0.95),
              height: 150.sp,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: getBorderRadiusFunc(10),
              ),
            ),
            Wrap(
              children: [
                LittleCountainer(),
                LittleCountainer(),
                LittleCountainer(),
                LittleCountainer(),
                LittleCountainer(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
class LittleCountainer extends StatelessWidget {
  const LittleCountainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      width: getWidth(context, 0.25),
      height: 50.sp,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: getBorderRadiusFunc(5),
      ),
    );
  }
}
