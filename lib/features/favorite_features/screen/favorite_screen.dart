import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/const/theme/colors.dart';
import 'package:prokala_myself/features/favorite_features/logic/bloc/favorite_bloc.dart';
import 'package:prokala_myself/features/favorite_features/logic/bloc/favorite_bloc.dart';
import 'package:prokala_myself/features/favorite_features/model/favorite_model.dart';
import 'package:prokala_myself/features/public_features/function/number_to_three.dart';

import '../../../const/responsive.dart';
import '../model/favorite_model.dart';
import '../services/favorite_repository.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  static const String screenName = '/favorite_screen';

  @override
  Widget build(BuildContext context) {
    final isMobile=Responsive.isMobile(context);
    final isDesktop=Responsive.isDesktop(context);
    final isTablet=Responsive.isTablet(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: BlocProvider(
          create: (context) =>
              FavoriteBloc(FavoriteRepository())..add(CallShowFavoriteEvent()),
          child: BlocBuilder<FavoriteBloc, FavoriteState>(
            builder: (context, state) {
              if (state is FavoriteLoadingState) {
                return Center(child: CircularProgressIndicator());
              }
              if (state is ShowFavoriteCompletedState) {
                return Column(
                  children: [
                    AppBar(
                      title: Text(
                        'علاقه مندی ها',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: SizedBox(
                        width: getAllWidth(context),
                        height: getAllHeight(context),
                        child: ListView.separated(
                          itemBuilder: (context, index) {
                            final favHelper =
                                state.favoriteModel.favorites![index];
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width:isMobile? 80.w:110.w,
                                  height:isMobile? 80.h:110.h,
                                  child: FadeInImage(
                                    placeholder: AssetImage(
                                      'assets/images/logo.png',
                                    ),
                                    placeholderErrorBuilder:
                                        (context, error, stackTrace) =>
                                            Container(),
                                    image: NetworkImage(favHelper.productImage!),
                                    imageErrorBuilder:
                                        (context, error, stackTrace) =>
                                            Image.asset('assets/images/logo.png'),
                                  ),
                                ),
                                Column(
                                  children: [
                                    Text(favHelper.productTitle!.length<10?
                                      favHelper.productTitle!:favHelper.productTitle!.substring(0,10),
                                      style: TextStyle(
                                        fontSize:isMobile? 14.sp:12.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      getFormatPrice(favHelper.productPrice!),
                                      style: TextStyle(
                                        fontSize:isMobile? 13.sp:11.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                  ),
                                  onPressed: () {
                                    BlocProvider.of<FavoriteBloc>(context).add(
                                      CallDeleteFavoriteEvent(
                                        state
                                            .favoriteModel
                                            .favorites![index]
                                            .id!
                                            ,
                                      ),
                                    );
                                  },
                                  child: Text(
                                    'حذف علاقه مندی',
                                    style: TextStyle(
                                      fontSize:isMobile? 16.sp:14.sp,
                                      fontWeight: FontWeight.bold,
                                      color: primaryColor,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                          separatorBuilder: (context, index) => Divider(),
                          itemCount: state.favoriteModel.favorites!.length,
                        ),
                      ),
                    ),
                  ],
                );
              }
              if (state is FavoriteErrorState) {
                return Text('eeeeeeeeeeeeeeeeee');
              }

              return SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
