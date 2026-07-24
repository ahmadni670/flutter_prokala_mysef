import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../const/shape/media_query.dart';

class ErrorScreenWidget extends StatelessWidget {
  const ErrorScreenWidget({
    super.key,
    required this.errorMsg,
    required this.function,
  });

  final String errorMsg;
  final Function function;

  @override
  Widget build(BuildContext context) {
    return FadeInDown(
      child: Padding(
        padding: const EdgeInsets.only(top: 120),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 10.sp,
          children: [
            Image.asset(
              'assets/images/dontknow.png',
              width: getAllWidth(context),
              height: getHeight(context, 0.3),
            ),
            Text(
              errorMsg,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ElevatedButton(
              onPressed: () {
                function();
              },
              child: Text(
                'تلاش مجدد',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                fixedSize: Size(
                  getWidth(context, 0.65),
                  getHeight(context, 0.06),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
