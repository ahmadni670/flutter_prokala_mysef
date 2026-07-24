import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/const/theme/colors.dart';
import 'package:prokala_myself/features/favorite_features/logic/bloc/favorite_bloc.dart';
import 'package:prokala_myself/features/favorite_features/logic/bloc/favorite_bloc.dart';
import 'package:prokala_myself/features/favorite_features/model/favorite_model.dart';
import 'package:prokala_myself/features/public_features/function/number_to_three.dart';

import '../model/favorite_model.dart';
import '../services/favorite_repository.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  static const String screenName = '/favorite_screen';

  @override
  Widget build(BuildContext context) {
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
                                FadeInImage(
                                  width: 80.sp,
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
                                Column(
                                  children: [
                                    Text(
                                      favHelper.productTitle!,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      getFormatPrice(favHelper.productPrice!),
                                      style: TextStyle(
                                        fontSize: 13.sp,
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
                                      fontSize: 16.sp,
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
