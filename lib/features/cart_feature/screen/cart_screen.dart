import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/const/theme/colors.dart';
import 'package:prokala_myself/features/cart_feature/logic/cart_bloc.dart';
import 'package:prokala_myself/features/cart_feature/model/cart_model.dart';
import 'package:prokala_myself/features/cart_feature/services/cart_repository.dart';
import 'package:prokala_myself/features/public_features/function/number_to_three.dart';
import 'package:prokala_myself/features/public_features/widget/empty_widget.dart';
import 'package:prokala_myself/features/public_features/widget/error_screen_widget.dart';
import 'package:prokala_myself/features/public_features/widget/search_widget.dart';

import '../../../const/responsive.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  static const String screenName = 'cart_screen';

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true,title: Text('سبد خرید شما' ,style: TextStyle(
        fontSize: 18.sp,color: Colors.black,
        fontWeight: FontWeight.bold,
      ),)),
      body: SafeArea(
        child: BlocProvider(
          create: (context) => CartBloc(CartRepository())..add(ShowCartEvent()),
          child: BlocConsumer<CartBloc, CartState>(
            builder: (context, state) {
              final isMobile=Responsive.isMobile(context);
              final isDesktop=Responsive.isDesktop(context);
              final isTablet=Responsive.isTablet(context);
              if (state is CartLoadingState) {
                return Center(child: CircularProgressIndicator());
              }
              if (state is ShowCartCompletedState) {
                final showHelper = state.cartModel.cart!;
                return showHelper.isEmpty
                    ? EmptyWidget(text: 'محصولی به سبد خرید اضافه نشده!')
                    : Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 10),
                        child: Column(
                          children: [
                            // SearchWidget(),
                            Expanded(
                              child: ListView.separated(
                                separatorBuilder: (context, index) => Divider(),
                                itemCount: state.cartModel.cart!.length,
                                itemBuilder: (context, index) {
                                  return SizedBox(
                                    width: getAllWidth(context),
                                    height:isMobile? getHeight(context, 0.25):isTablet?getHeight(context, 0.45):getHeight(context, 0.65),
                                    child: Column(
                                      children: [
                                        Row(
                                          spacing: 7.w,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            FadeInImage(
                                              placeholder: AssetImage(
                                                'assets/images/intro/logo.png',
                                              ),
                                              image: NetworkImage(
                                                showHelper[index].productImage!,
                                              ),
                                              width: 130.sp,
                                              height: 130.sp,imageErrorBuilder: (context, error, stackTrace) => Container(),
                                              placeholderErrorBuilder: (context, error, stackTrace) => Container(),
                                            ),

                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              spacing: 10.h,
                                              children: [
                                                Text( showHelper[index]
                                                    .productTitle!
                                                    .toString().length<10?
                                                  showHelper[index]
                                                      .productTitle!
                                                      .toString():
                                                showHelper[index]
                                                    .productTitle!
                                                    .toString()
                                                      .toString().substring(0,10),
                                                  style: TextStyle(
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Text(
                                                  '${getFormatPrice(showHelper[index].productPrice.toString())}  تومان ',
                                                  style: TextStyle(
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),

                                                Card(
                                                  child: Row(
                                                    children: [
                                                      IconButton(
                                                        onPressed: () {
                                                          BlocProvider.of<CartBloc>(
                                                            context,
                                                          ).add(
                                                            ChangeCartCountEvent(
                                                              showHelper[index]
                                                                  .productId!
                                                                  .toString(),
                                                              showHelper[index]
                                                                  .cartId!
                                                                  .toString(),
                                                              (showHelper[index]
                                                                          .count! +
                                                                      1)
                                                                  .toString(),
                                                            ),
                                                          );
                                                        },
                                                        icon: Icon(Icons.add),
                                                      ),
                                                      Text(
                                                        (showHelper[index]
                                                                .count!)
                                                            .toString(),
                                                        style: TextStyle(
                                                          fontSize: 18.sp,
                                                        ),
                                                      ),
                                                      showHelper[index].count ==
                                                              1
                                                          ?
                                                            ///delete item
                                                            IconButton(
                                                              onPressed: () {
                                                                BlocProvider.of<CartBloc>(
                                                                  context,
                                                                ).add(
                                                                  DeleteItemEvent(
                                                                    showHelper[index]
                                                                        .cartId
                                                                        .toString(),
                                                                  ),
                                                                );
                                                              },
                                                              icon: Icon(
                                                                Icons
                                                                    .delete_forever,
                                                                color:
                                                                    primaryColor,
                                                              ),
                                                            )
                                                          ///reduce count
                                                          : IconButton(
                                                              onPressed: () {
                                                                BlocProvider.of<CartBloc>(
                                                                  context,
                                                                ).add(
                                                                  ChangeCartCountEvent(
                                                                    showHelper[index]
                                                                        .productId!
                                                                        .toString(),
                                                                    showHelper[index]
                                                                        .cartId!
                                                                        .toString(),
                                                                    (showHelper[index].count! -
                                                                            1)
                                                                        .toString(),
                                                                  ),
                                                                );
                                                              },
                                                              icon: Icon(
                                                                Icons.remove,
                                                              ),
                                                            ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'هزینه ارسال',
                                              style: TextStyle(
                                                fontSize: 16.sp,
                                                color: Colors.green,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              showHelper[index].deliveryPrice ==
                                                      0
                                                  ? 'رایگان'
                                                  : '${getFormatPrice(showHelper[index].deliveryPrice!.toString())} تومان ',

                                              style: TextStyle(
                                                fontSize: 16.sp,
                                                color: Colors.green,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),

                            Card(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  ElevatedButton(
                                    onPressed: () {},
                                    child: Text(
                                      'ادامه خرید',
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    BlocProvider.of<CartBloc>(
                                          context,
                                        ).totalPrice.isEmpty
                                        ? getFormatPrice(
                                                state.cartModel.cartTotal
                                                    .toString(),
                                              ) +
                                              '  تومان'
                                        : getFormatPrice(
                                            BlocProvider.of<CartBloc>(
                                              context,
                                            ).totalPrice,
                                          ),
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
              }
              if (state is CartErrorState) {
                return ErrorScreenWidget(
                  errorMsg: state.errorMessage.errorMsg!,
                  function: () {
                    BlocProvider.of<CartBloc>(context).add(ShowCartEvent());
                  },
                );
              }
              return Text(
                'hhhhhhhhhhhhhhhh',
                style: TextStyle(color: Colors.orange),
              );
            },

            listener: (context, state) {},
          ),
        ),
      ),
    );
  }
}
