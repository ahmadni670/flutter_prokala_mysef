import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prokala_myself/features/cart_feature/screen/cart_screen.dart';
import 'package:prokala_myself/features/public_features/logic/token_check_cubit.dart';
import 'package:prokala_myself/features/public_features/widget/snack_bar_widget.dart';

import '../../../const/shape/media_query.dart';
import '../screens/detail_screen.dart';

class TopSectionWidget extends StatelessWidget {
  const TopSectionWidget({
    super.key,
    required this.id,
    required this.detailStatus,
  });

  final String id;
  final bool detailStatus;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: getAllWidth(
        context,
      ),
      height: getHeight(
        context,
        0.05,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back),
          ),
          Row(
            children: [
              BlocBuilder<TokenCheckCubit,TokenCheckState>(
                builder: (context, state) {
                  return IconButton(
                    onPressed: () {
                      if(state is TokenCheckIsLog){
                        Navigator.of(context).pushNamed(CartScreen.screenName);}
                      else{getSnackBarWidget(context,'وارد حساب کاربری شوید', Colors.red);}
                    },
                    icon: Icon(Icons.shopping_basket_outlined),
                  );
                },
              ),

              FavoriteButton(id: id, detailStatus: detailStatus),
            ],
          ),
        ],
      ),
    );
  }
}