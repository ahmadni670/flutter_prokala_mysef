import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/responsive.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/const/theme/colors.dart';
import 'package:prokala_myself/features/home_features/screens/home_screen.dart';
import 'package:prokala_myself/features/intro_features/logic/intro_cubit.dart';
import 'package:prokala_myself/features/intro_features/pref/shared_pref.dart';
import 'package:prokala_myself/features/public_features/screens/bottom_nav_bar.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class IntroScreen extends StatefulWidget {
  IntroScreen({super.key});

  static const String ScreenName = '/intro_screen';

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _controller = PageController();


  List<Widget> pageviewList = [
    PageviewWidget(
      img: 'assets/images/intro/Apple-iPad-PNG-Free-Download.png',
      title: 'موبایل',
      desc: 'بهترین مارک با نازل ترین قیمت',
    ),
    PageviewWidget(
      img: 'assets/images/intro/iphone-x-pictures-45229.png',
      title: 'تبلت',
      desc: 'بهترین مارک با نازل ترین قیمت',
    ),
    PageviewWidget(
      img: 'assets/images/intro/pngwing.com.png',
      title: 'لبتاب',
      desc: 'بهترین مارک با نازل ترین قیمت',
    ),
    PageviewWidget(
      img: 'assets/images/intro/pngwing.com1.png',
      title: 'لبتاب',
      desc: 'بهترین مارک با نازل ترین قیمت',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isDesktop=Responsive.isDesktop(context);
    final bool isTablet=Responsive.isTablet(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          spacing: 10.sp,
          children: [
            ClipPath(
              clipper: WaveClipperOne(),
              child: Container(
                width: getAllWidth(context),
                height:getHeight(context,0.25),
                color: primaryColor,
              ),
            ),
            BlocBuilder<IntroCubit, int>(
              builder: (context, state) {
                return Column(children: [
                  SizedBox(
                    width: getWidth(context, 0.5),
                    height:isDesktop?getHeight(context,0.4):
                    getHeight(context,0.5),
                    child: PageView.builder(
                      onPageChanged: (value) {
                        BlocProvider.of<IntroCubit>(context).changeIndex(value);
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
                      fixedSize:isDesktop? Size(getWidth(context, 0.2), 10.sp):isTablet?Size(getWidth(context, 0.3), 15.sp):
                      Size(getWidth(context, 0.4), 20.sp)
                    ),
                    onPressed: () {
                      if(BlocProvider.of<IntroCubit>(context).pageviewCounter<3){
                        _controller.nextPage(
                        duration: Duration(milliseconds: 600),
                        curve: Curves.ease,
                      );}
                      else{
                        SharedPref().setIntroStatus();
                        Navigator.of(context).pushNamedAndRemoveUntil(BottomNavBarScreen.ScreenName,(route) => false,);
                      }
                    },
                    child: Text(BlocProvider
                        .of<IntroCubit>(context)
                        .pageviewCounter < 3 ? 'بزن بعدی' : 'بزن بریم',
                        style: TextStyle(fontSize: isDesktop?6.sp:isTablet?10.sp:13.sp)),
                  ),

                  SmoothPageIndicator(
                    controller: _controller,
                    count: pageviewList.length,
                    onDotClicked: (index) =>
                        _controller.nextPage(
                          duration: Duration(microseconds: 500),
                          curve: Curves.ease,
                        ),
                  ),
                ],);
              },
            )
        
          ],
        ),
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
    final bool isDesktop=Responsive.isDesktop(context);
    final bool isTablet=Responsive.isTablet(context);
/// wrape in expanded
    return Column(
      spacing: 2.sp,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 15),
          child:isDesktop? Image.asset(img,width: 120.w,height: 120.h):isTablet?Image.asset(img,width: 105.w, height: 105.h)
          :Image.asset(img,width: 120.w, height: 120.h)
        ),
        Text(
          title,
          style: TextStyle(
            fontSize:isDesktop?8.sp:isTablet?11.sp:15.sp,
            fontFamily: 'bold',
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          desc,
          style: TextStyle(
              fontSize:isDesktop?8.sp:isTablet?11.sp:15.sp,
              fontFamily: 'normal'),
        ),
      ],
    );
  }
}
