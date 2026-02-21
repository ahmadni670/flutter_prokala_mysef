import 'package:flutter/material.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/const/theme/colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class IntroScreen extends StatefulWidget {
  IntroScreen({super.key});

  static const String ScreenName = '/intro_screen';

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _controller = PageController();

  int pageviewCounter=0;

  List<Widget> pageviewList = [
    PageviewWidget(
      img: 'assets/images/intro/Apple-iPad-PNG-Free-Download.png',
      title: 'موبایل',
      desc: 'بهرین مارک با نازل ترین قیمت',
    ),
    PageviewWidget(
      img: 'assets/images/intro/iphone-x-pictures-45229.png',
      title: 'تبلت',
      desc: 'بهرین مارک با نازل ترین قیمت',
    ),
    PageviewWidget(
      img: 'assets/images/intro/pngwing.com.png',
      title: 'لبتاب',
      desc: 'بهرین مارک با نازل ترین قیمت',
    ),
    PageviewWidget(
      img: 'assets/images/intro/pngwing.com1.png',
      title: 'لبتاب',
      desc: 'بهرین مارک با نازل ترین قیمت',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        spacing: 10.sp,
        children: [
          ClipPath(
            clipper: WaveClipperOne(),
            child: Container(
              width: getAllWidth(context),
              height: 200,
              color: primaryColor,
            ),
          ),
          Container(
            width: getWidth(context, 0.65),
            height: 280,
            child: PageView.builder(
              onPageChanged: (value) {
                setState(() {
                  pageviewCounter=value;
                });

              },
              controller: _controller,
              itemCount: pageviewList.length,
              itemBuilder: (context, index) {
                return pageviewList[index];
              },
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              fixedSize: Size(getWidth(context, 0.4), 45),
            ),
            onPressed: () {
              _controller.nextPage(
                duration: Duration(milliseconds: 600),
                curve: Curves.ease,
              );
            },
            child: Text(pageviewCounter<3?'بزن بعدی':'بزن بریم', style: TextStyle(fontSize: 18)),
          ),

          SmoothPageIndicator(
            controller: _controller,
            count: pageviewList.length,
            onDotClicked: (index) => _controller.nextPage(
              duration: Duration(microseconds: 500),
              curve: Curves.ease,
            ),
          ),
        ],
      ),
    );
  }
}

class PageviewWidget extends StatelessWidget {
  const PageviewWidget({
    super.key,
    required this.img,
    required this.title,
    required this.desc,
  });

  final String img;
  final String title;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 5.sp,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 40),
          child: Image.asset(img, height: 160),
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: 22.sp,
            fontFamily: 'bold',
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          desc,
          style: TextStyle(fontSize: 18.sp, fontFamily: 'normal'),
        ),
      ],
    );
  }
}
