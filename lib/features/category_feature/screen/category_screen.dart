import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/features/category_feature/logic/category_bloc.dart';
import 'package:prokala_myself/features/category_feature/model/category_model.dart';
import 'package:prokala_myself/features/category_feature/screen/all_category_screen.dart';
import 'package:prokala_myself/features/category_feature/services/category_repository.dart';
import 'package:prokala_myself/features/home_features/widget/shimmer_widget.dart';
import 'package:prokala_myself/features/public_features/widget/error_screen_widget.dart';
import 'package:prokala_myself/features/public_features/widget/search_widget.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  static const String ScreenName = '/category_screen';

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<CategoryBloc>(context).add(CallCategoryEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CategoryBloc(CategoryRepository())..add(CallCategoryEvent()),
      child: BlocBuilder<CategoryBloc, CategoryState>(
        builder: (context, state) {
          if (state is CategoryLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is CategoryCompletedState) {
            CategoryModel categoryModel = state.categoryModel;
            return CustomScrollView(
              slivers: [
                SearchWidget(),
                SliverList(
                  delegate: SliverChildListDelegate.fixed([
                    SizedBox(
                      width: getAllWidth(context),
                      height:
                          getAllHeight(context) -
                          kBottomNavigationBarHeight *
                              MediaQuery.of(context).devicePixelRatio,
                      child: CategortItemsWidget(categoryModel: categoryModel),
                    ),
                  ]),
                ),
              ],
            );
          }
          if (state is CategoryErrorState) {
            return ErrorScreenWidget(
              errorMsg: state.error.errorMsg!,
              function: () {
                BlocProvider.of<CategoryBloc>(context).add(CallCategoryEvent());
              },
            );
          }
          return Container();
        },
      ),
    );
  }
}

class CategortItemsWidget extends StatelessWidget {
  const CategortItemsWidget({super.key, required this.categoryModel});

  final CategoryModel categoryModel;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: categoryModel.category!.length,
      itemBuilder: (context, index) {
        final CatHelper = categoryModel.category![index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                CatHelper.title!,
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: 'bold',
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                width: getAllWidth(context),
                height: getHeight(context, 0.22),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: CatHelper.subCategory!.length,
                  itemBuilder: (context, index) {
                    return CatHelper.subCategory![index].image == null
                        ? Container()
                        : GestureDetector(
                            onTap: () {

                              Navigator.of(context).pushNamed(
                                AllCategoryScreen.screenName,
                                arguments: {'allCategoryId': CatHelper.subCategory![index].id.toString()},
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.all(10.sp),
                              margin: EdgeInsets.all(5.sp),

                              decoration: BoxDecoration(
                                color: Colors.grey.shade400,
                                borderRadius: BorderRadius.circular(12.sp),
                              ),
                              child: Column(
                                children: [
                                  FadeInImage(
                                    placeholder: AssetImage(
                                      'assets/images/logo.png',
                                    ),
                                    // height: getHeight(context, 0.4),
                                    placeholderErrorBuilder:
                                        (context, error, stackTrace) =>
                                            Container(),
                                    image: NetworkImage(
                                      CatHelper.subCategory![index].image!,
                                    ),
                                    width: getWidth(context, 0.29),
                                    height: getWidth(context, 0.29),
                                    fit: BoxFit.cover,
                                    imageErrorBuilder:
                                        (context, error, stackTrace) =>
                                            Image.asset(
                                              'assets/images/logo.png',
                                            ),
                                  ),
                                  SizedBox(height: 10.sp),
                                  Text(
                                    CatHelper.subCategory![index].title!,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: 'bold',
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                  ),
                                ],
                              ),
                            ),
                          );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
