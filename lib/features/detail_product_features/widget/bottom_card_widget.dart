import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/features/authication_features/screens/auth_screen.dart';

import '../../../const/responsive.dart';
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
    final isMobile=Responsive.isMobile(context);
    final isDesktop=Responsive.isDesktop(context);
    final isTablet=Responsive.isTablet(context);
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
                          'اضافه شده',
                          style: TextStyle(
                            fontSize:isMobile?18.sp: 15.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                          : ElevatedButton(
                        onPressed: () {
                          BlocProvider.of<CartBloc>(
                            context,
                          ).add(AddToCartEvent(id));
                        },
                        child: Text(
                          'خرید',
                          style: TextStyle(
                            fontSize:isMobile?18.sp: 15.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    }
                    return ElevatedButton(
                      onPressed: () {

                      },
                      child: Text(
                        'ابتدا وارد شوید',
                        style: TextStyle(
                          fontSize:isMobile?16.sp: 15.sp,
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
            style: TextStyle(fontSize:isMobile?18.sp: 15.sp, fontWeight: FontWeight.bold),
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
                      fontSize:isMobile?18.sp: 15.sp,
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
                      fontSize: isDesktop?15.sp:17.sp,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.lineThrough,
                      decorationThickness: 2.5,
                    ),
                  ),
                  Text(
                    style: TextStyle(
                      fontSize:isDesktop?15.sp: 17.sp,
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