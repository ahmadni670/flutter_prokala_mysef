import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/features/authication_features/screens/auth_screen.dart';

import '../../../const/theme/colors.dart';
import '../../cart_feature/logic/cart_bloc.dart';
import '../../cart_feature/services/cart_repository.dart';
import '../../public_features/function/number_to_three.dart';
import '../../public_features/logic/token_check_cubit.dart';
import '../../public_features/widget/snack_bar_widget.dart';
import '../model/detail_model.dart';

class BottomCardWidget extends StatelessWidget {
  const BottomCardWidget({super.key, required this.id, required this.helper});

  final String id;
  final DetailModel helper;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          BlocProvider(
            create: (context) => CartBloc(CartRepository()),
            child: BlocConsumer<CartBloc, CartState>(
              listener: (context, state) {
                if (state is CartCompletedState) {
                  getSnackBarWidget(
                    context,
                    'با موفقیت اضافه شد',
                    Colors.green,
                  );
                  helper.checkCart = true;
                }
                if (state is CartErrorState) {
                  getSnackBarWidget(
                    context,
                    state.errorMessage.errorMsg!,
                    Colors.red,
                  );
                }
              },
              builder: (context, state) {
                if (state is CartLoadingState) {
                  return CircularProgressIndicator();
                }
                return BlocBuilder<TokenCheckCubit, TokenCheckState>(
                  builder: (context, state) {
                    if (state is TokenCheckIsLog) {
                      return helper.checkCart!
                          ? ElevatedButton(
                        onPressed: null,
                        child: Text(
                          'به سبد خرید اضافه شده',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                          : ElevatedButton(
                        ///TODO relation between add and show cart
                        onPressed: () {
                          BlocProvider.of<CartBloc>(
                            context,
                          ).add(AddToCartEvent(id));
                        },
                        child: Text(
                          'خرید',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    }
                    return ElevatedButton(
                      onPressed: () {

                      },
                      child: Text(
                        'لطفا وارد حساب کاربری شوید',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          helper.percent == '0' || helper.totalPrice == 0
              ? Text(
            '${getFormatPrice(helper.product!.defaultPrice!)} تومان ',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          )
              : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  child: Text(
                    '${helper.percent!}%',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              Column(
                children: [
                  Text(
                    '${getFormatPrice(helper.product!.defaultPrice!)} تومان ',
                    style: TextStyle(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.lineThrough,
                      decorationThickness: 2.5,
                    ),
                  ),
                  Text(
                    style: TextStyle(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    '${getFormatPrice(helper.totalPrice!.toString())} تومان ',
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}