import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/features/category_feature/model/all_category_model.dart';
import 'package:prokala_myself/features/category_feature/widget/all_cat_items_widget.dart';
import 'package:prokala_myself/features/public_features/widget/error_screen_widget.dart';
import 'package:prokala_myself/features/search_feature/logic/search_bloc.dart';
import 'package:prokala_myself/features/search_feature/logic/search_bloc.dart';
import 'package:prokala_myself/features/search_feature/model/search_model.dart';

import '../services/search_repository.dart';

class SearchScreen extends StatelessWidget {
  static const String screenName = '/search_screen';

  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _controller = TextEditingController();
    return Scaffold(
      body: SafeArea(
        child: BlocProvider(
          create: (context) => SearchBloc(SearchRepository()),
          child: Builder(
            builder: (context) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: TextField(
                        controller: _controller,
                        decoration: InputDecoration(
                          prefix: Icon(Icons.search),
                          label: Text('جستجو'),
                        ),
                        onSubmitted: (v) {
                          BlocProvider.of<SearchBloc>(
                            context,
                          ).add(CallSearchEvent(_controller.text));
                        },
                      ),
                    ),
                    BlocBuilder<SearchBloc, SearchState>(
                      builder: (context, state) {
                        // print(state.runtimeType);
                        if (state is SearchLoadingState) {
                          return Center(child: CircularProgressIndicator());
                        }
                        if (state is SearchCompletedState) {
                          return SizedBox(
                            height: getHeight(context, 0.8),
                            width: getAllWidth(context),
                            child: state.searchModel.searchProducts == null
                                ? Center(
                                  child: Column(
                                    spacing: 20.sp,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Image.asset('assets/images/dontknow.png',width: getWidth(context,0.7),),
                                      Text(
                                          'محصول موردنظر پیدا نشد',
                                          style: TextStyle(fontSize: 18.sp,
                                          fontWeight: FontWeight.bold),
                                        ),
                                    ],
                                  ),
                                )
                                : AllCatItemsWidget(
                                    allCatHelper:
                                        state.searchModel.searchProducts!,
                                  ),
                          );
                        }
                        if (state is SearchErrorState) {
                          return ErrorScreenWidget(
                            errorMsg: state.errorMessage.errorMsg!,
                            function: () {
                              return Center(child: Text('aaaaaaaaaaaaa'));
                            },
                          );
                        }
                        return SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
