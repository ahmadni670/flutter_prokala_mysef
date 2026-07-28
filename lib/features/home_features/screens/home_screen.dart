import 'package:animate_do/animate_do.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/border_redius.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/const/theme/colors.dart';
import 'package:prokala_myself/features/home_features/logic/bloc/home_bloc.dart';
import 'package:prokala_myself/features/home_features/logic/home_cubit.dart';
import 'package:prokala_myself/features/home_features/model/home_model.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../../const/responsive.dart';
import '../../public_features/widget/error_screen_widget.dart';
import '../../public_features/widget/search_widget.dart';
import '../widget/amazing_widget.dart';
import '../widget/brands_widget.dart';
import '../widget/carousel_widget.dart';
import '../widget/category_banner_widget.dart';
import '../widget/random_cols_widget.dart';
import '../widget/shimmer_widget.dart';
import '../widget/two_banner_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String ScreenName = '/home_screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<HomeBloc>(context).add(CallHomeEvent());
  }

  @override
  Widget build(BuildContext context) {
    final isMobile=Responsive.isMobile(context);
    final isDesktop=Responsive.isDesktop(context);
    final isTablet=Responsive.isTablet(context);
    return RefreshIndicator(
      onRefresh: () async {
        BlocProvider.of<HomeBloc>(context).add(CallHomeEvent());
      },
      child: CustomScrollView(
        slivers: [
          SearchWidget(),
          SliverList(
            delegate: SliverChildListDelegate.fixed([
              BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  if (state is HomeLoadingState) {
                    return ShimmerWidget();
                  }
                  if (state is HomeCompletedState) {
                    HomeModel homeModel = state.homeModel;
                    return homeModel.sliders == null
                        ? Container()
                        : BlocProvider(
                      create: (context) => HomeCubit(),
                      child: BlocBuilder<HomeCubit, int>(
                        builder: (context, state) {
                          return SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  CarouselWidget(homeModel: homeModel),
                                  BrandsWidget(homeModel: homeModel),
                                  AmazingsWidget(homeModel: homeModel),
                                  SizedBox(height: 7.h,),
                                  RandomColSWidget(
                                    list: homeModel.random!,
                                    title: 'محصولات پرفروش', height:
                                  isMobile?340: isTablet?320:320
                                  , watchAllId: null,
                                  ),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(
                                      10.sp,
                                    ),
                                    child: SizedBox(
                                      width: getAllWidth(context),
                                      height: isMobile?110.h:isDesktop? 120.h:100.h,
                                      // isMobile?320.h: isTablet?310.h:320.h,
                                      child: FadeInImage(
                                        placeholder: AssetImage(
                                          'assets/images/logo.png',
                                        ),
                                        placeholderErrorBuilder:
                                            (context, error, stackTrace) =>
                                            Container(),
                                        image: NetworkImage(
                                          homeModel.topBanner!.image!,
                                        ),

                                        fit: BoxFit.cover,
                                        placeholderFit: BoxFit.contain,
                                        imageErrorBuilder:
                                            (context, error, stackTrace) =>
                                            Image.asset(
                                              'assets/images/logo.png',
                                            ),
                                      ),
                                    ),
                                  ),

                                  RandomColSWidget(
                                    list: homeModel.colOne!,
                                    title: homeModel.ColOneName,
                                      height:
                                      isMobile?520: isTablet?580:650,
                                      watchAllId:homeModel.colOneId.toString(),
                                  ),

                                  TwoBannerWidget(homeModel: homeModel),
                                  RandomColSWidget(
                                      list: homeModel.colTwo!,
                                      title: homeModel.ColTwoName,
                                      height: 250
                                      ,watchAllId:homeModel.colTwoId.toString(),
                                  ),
                                  RandomColSWidget(
                                      list: homeModel.colThree!,
                                      title: homeModel.ColThreeName,
                                      height: 350
                                      ,watchAllId:homeModel.colThreeId.toString(),
                                  ),
                                  RandomColSWidget(
                                      list: homeModel.colFour!,
                                      title: homeModel.ColFourName,
                                      height: 250
                                      ,watchAllId:homeModel.colFourId.toString(),
                                  ),
                                  RandomColSWidget(
                                      list: homeModel.colFive!,
                                      title: homeModel.ColFiveName,
                                      height: 130
                                      ,watchAllId:homeModel.colFiveId.toString(),
                                  ),
                                  SizedBox(height: 15.sp,),
                                  CategoryBannerWidget(
                                    homeModel: homeModel,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }
                  if (state is HomeErrorState) {
                    return ErrorScreenWidget(
                      errorMsg: state.error.errorMsg.toString(),
                      function: () {
                        BlocProvider.of<HomeBloc>(context).add(CallHomeEvent());
                      }
                      ,
                    );
                  }
                  return Container(
                    decoration: BoxDecoration(color: Colors.orange),
                    width: getAllWidth(context),
                    height: getAllHeight(context),
                  );
                },
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

