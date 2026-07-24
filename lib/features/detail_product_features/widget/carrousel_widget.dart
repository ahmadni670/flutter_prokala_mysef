import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../const/shape/media_query.dart';
import '../logic/cubit/detail_cubit.dart';

class CarroselWidget extends StatelessWidget {
  const CarroselWidget({
    super.key,
    required this.carouselHelper,
  });

  final List<String> carouselHelper;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DetailCubit(),
      child: BlocBuilder<DetailCubit, int>(
        builder: (context, state) {
          return CarouselSlider.builder(

            itemCount: carouselHelper.length,
            itemBuilder:
                (
                context,
                index,
                realIndex,
                ) => Column(
              children: [
                Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 10,
                  ),
                  child: FadeInImage(
                    placeholder: AssetImage(
                      'assets/images/logo.png',
                    ),
                    placeholderErrorBuilder:
                        (
                        context,
                        error,
                        stackTrace,
                        ) => Container(),
                    image: NetworkImage(
                      carouselHelper[index],
                    ),
                    width: getAllWidth(
                      context,
                    ),
                    height: getHeight(
                      context,
                      0.2,
                    ),
                    fit: BoxFit.cover,
                    imageErrorBuilder:
                        (
                        context,
                        error,
                        stackTrace,
                        ) => Image.asset(
                      'assets/images/logo.png',
                    ),
                  ),
                ),
                SizedBox(height: 10.sp),
                AnimatedSmoothIndicator(
                  activeIndex:
                  BlocProvider.of<
                      DetailCubit
                  >(context)
                      .currentIndex,
                  count:
                  carouselHelper.length,
                ),
              ],
            ),
            options: CarouselOptions(
              onPageChanged: (index, reason) {
                BlocProvider.of<DetailCubit>(
                  context,
                ).ChangeIndex(index);
              },
            ),
          );
        },
      ),
    );
  }
}