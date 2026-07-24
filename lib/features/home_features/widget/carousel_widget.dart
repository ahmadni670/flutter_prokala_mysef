import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../logic/home_cubit.dart';
import '../model/home_model.dart';

class CarouselWidget extends StatelessWidget {
  const CarouselWidget({super.key, required this.homeModel});

  final HomeModel homeModel;

  @override
  Widget build(BuildContext context) {
    return  homeModel.sliders==null? SizedBox.shrink():Column(
      children: [
        CarouselSlider.builder(
          itemCount: homeModel.sliders!.length,
          itemBuilder: (context, index, realIndex) {
            return Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 10),
              child: GestureDetector(
                onTap: () async {
                  final url = homeModel.sliders![index].link;
                  try {
                    await launchUrlString(
                      url!,
                      mode: LaunchMode.externalApplication,
                    );
                  } catch (e) {
                    debugPrint(e.toString());
                  }
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.sp),
                  child: FadeInImage(
                    placeholder: AssetImage('assets/images/logo.png'),
                    placeholderErrorBuilder: (context, error, stackTrace) =>
                        Container(),
                    image: NetworkImage(homeModel.sliders![index].image!),
                    imageErrorBuilder: (context, error, stackTrace) =>
                        Image.asset('assets/images/logo.png'),
                  ),
                ),
              ),
            );
          },
          options: CarouselOptions(
            height: 120.sp,
            viewportFraction: 0.9,
            initialPage: 0,
            reverse: false,
            autoPlay: true,
            autoPlayInterval: Duration(seconds: 3),
            onPageChanged: (index, reason) {
              BlocProvider.of<HomeCubit>(context).ChangeCurrentIndex(index);
            },
          ),
        ),
        AnimatedSmoothIndicator(
          activeIndex: BlocProvider
              .of<HomeCubit>(context)
              .CurrentIndex,
          count: homeModel.sliders!.length,
        ),
      ],
    );
  }
}
