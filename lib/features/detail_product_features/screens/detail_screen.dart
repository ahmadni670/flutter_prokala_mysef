import 'package:carousel_slider/carousel_slider.dart';
import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/theme/colors.dart';
import 'package:prokala_myself/features/cart_feature/logic/cart_bloc.dart';
import 'package:prokala_myself/features/cart_feature/services/cart_repository.dart';
import 'package:prokala_myself/features/detail_product_features/logic/bloc/detail_bloc.dart';
import 'package:prokala_myself/features/detail_product_features/logic/cubit/detail_cubit.dart';
import 'package:prokala_myself/features/detail_product_features/model/detail_model.dart';
import 'package:prokala_myself/features/detail_product_features/services/detail_repository.dart';
import 'package:prokala_myself/features/favorite_features/services/favorite_repository.dart';
import 'package:prokala_myself/features/public_features/function/number_to_three.dart';
import 'package:prokala_myself/features/public_features/logic/token_check_cubit.dart';
import 'package:prokala_myself/features/public_features/widget/error_screen_widget.dart';
import 'package:prokala_myself/features/public_features/widget/snack_bar_widget.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../const/shape/media_query.dart';
import '../../favorite_features/logic/bloc/favorite_bloc.dart';
import '../widget/body_section_widget.dart';
import '../widget/bottom_card_widget.dart';
import '../widget/carrousel_widget.dart';
import '../widget/top_section_widget.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  static const String screenName = 'detail_screen';

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> arguments =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    return Scaffold(
      body: SafeArea(
        child: BlocProvider(
          create: (context) =>
              DetailBloc(DetailRepository())
                ..add(CallDetailEvent(arguments['product_id'].toString())),
          child: BlocConsumer<DetailBloc, DetailState>(
            builder: (context, state) {
              if (state is DetailCompletedState) {
                final helper = state.detailModel;
                final carouselHelper = BlocProvider.of<DetailBloc>(
                  context,
                ).detailGallery;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  child: Column(
                    children: [
                      TopSectionWidget(
                        id: arguments['product_id'].toString(),
                        detailStatus: helper.fav!,
                      ),
                      BodySectionWidget(
                        helper: helper,
                        carrousel: carouselHelper,
                      ),
                      BottomCardWidget(
                        id: arguments['product_id'].toString(),
                        helper: helper,
                      ),
                    ],
                  ),
                );
              }

              if (state is DetailLoadingState) {
                return Center(child: CircularProgressIndicator());
              }
              if (state is DetailErrorState) {
                return ErrorScreenWidget(
                  errorMsg: state.errorMessage.errorMsg!,
                  function: () {
                    BlocProvider.of<DetailBloc>(
                      context,
                    ).add(CallDetailEvent(arguments['product_id'].toString()));
                  },
                );
              }
              return Container();
            },
            listener: (BuildContext context, DetailState state) {},
          ),
        ),
      ),
    );
  }
}



class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    super.key,
    required this.id,
    required this.detailStatus,
  });

  final String id;
  final bool detailStatus;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TokenCheckCubit, TokenCheckState>(
      builder: (context, state) {
        if (state is TokenCheckIsLog) {
          return FavoriteButtonWithToken(id: id, favStatus: detailStatus);
        }
        return IconButton(
          onPressed: () {
            getSnackBarWidget(
              context,
              'لطفا وارد حساب کاربری شوید',
              Colors.red,
            );
          },
          icon: Icon(Icons.favorite_outline),
        );
      },
    );
  }
}

class FavoriteButtonWithToken extends StatelessWidget {
  FavoriteButtonWithToken({
    super.key,
    required this.id,
    required this.favStatus,
  });

  final String id;
  bool favStatus;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FavoriteBloc(FavoriteRepository()),
      child: BlocConsumer<FavoriteBloc, FavoriteState>(
        listener: (context, state) {
          if (state is AddToFavoriteCompletedState) {
            if (state.status) {
              getSnackBarWidget(
                context,
                'محصول به علاقه مندی ها اضافه شد.',
                Colors.green,
              );
              favStatus = true;
            } else {
              getSnackBarWidget(
                context,
                'محصول از علاقه مندی ها حذف شد.',
                Colors.green,
              );
              favStatus = false;
            }
          }
          if (state is FavoriteErrorState) {
            getSnackBarWidget(
              context,
              state.errorMessage.errorMsg!,
              Colors.red,
            );
          }
        },
        builder: (context, state) {
          if (state is FavoriteLoadingState) {
            return CircularProgressIndicator();
          }
          return IconButton(
            onPressed: () {
              BlocProvider.of<FavoriteBloc>(
                context,
              ).add(CallAddToFavoriteEvent(id));
            },
            icon: favStatus
                ? Icon(Icons.favorite, color: Colors.red)
                : Icon(Icons.favorite_outline),
          );
        },
      ),
    );
  }
}




