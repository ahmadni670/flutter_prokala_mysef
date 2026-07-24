import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/features/category_feature/logic/category_bloc.dart';
import 'package:prokala_myself/features/category_feature/model/all_category_model.dart';
import 'package:prokala_myself/features/category_feature/services/category_repository.dart';
import 'package:prokala_myself/features/detail_product_features/screens/detail_screen.dart';

import '../../public_features/widget/empty_widget.dart';
import '../../public_features/widget/error_screen_widget.dart';
import '../widget/all_cat_items_widget.dart';

class AllCategoryScreen extends StatelessWidget {
  const AllCategoryScreen({super.key});

  static const String screenName = '/all_category_screen';

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> arguments =
    ModalRoute
        .of(context)!
        .settings
        .arguments as Map<String, dynamic>;
    return Scaffold(
      body: BlocProvider(
        create: (context) =>
        CategoryBloc(CategoryRepository())
          ..add(CallAllCategoryEvent(arguments['allCategoryId'])),
        child: BlocBuilder<CategoryBloc, CategoryState>(
          builder: (context, state) {
            if (state is CategoryLoadingState) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is AllCategoryCompletedState) {
              final allCatHelper =
                  state.allCategoryModel.product ??
                      null; //if there was not any items in that category
              return SizedBox(
                  width: getAllWidth(context),
                  height: getAllHeight(context),
                  child: allCatHelper == null
                      ? EmptyWidget(text: 'محصول مورد نظر دسته بندی ندارد!',)
                      : AllCatItemsWidget(allCatHelper: allCatHelper,)
              );
            }
            if (state is CategoryErrorState) {
              return ErrorScreenWidget(
                errorMsg: state.error.errorMsg!,
                function: () {
                  BlocProvider.of<CategoryBloc>(
                    context,
                  ).add(CallAllCategoryEvent(arguments['allCategoryId']));
                },
              );
            }
            return SizedBox.shrink();
          },
        ),
      ),
    );
  }
}


