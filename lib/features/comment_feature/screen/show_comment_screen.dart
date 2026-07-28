import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/features/authication_features/screens/auth_screen.dart';
import 'package:prokala_myself/features/comment_feature/logic/bloc/comment_bloc.dart';
import 'package:prokala_myself/features/comment_feature/screen/add_comment_screen.dart';
import 'package:prokala_myself/features/comment_feature/services/comment_repository.dart';
import 'package:prokala_myself/features/public_features/logic/token_check_cubit.dart';

import '../../../const/responsive.dart';

class ShowCommentScreen extends StatelessWidget {
  const ShowCommentScreen({super.key});

  static const String screenName = '/show_comment_screen';

  @override
  Widget build(BuildContext context) {
    final isMobile=Responsive.isMobile(context);
    final isDesktop=Responsive.isDesktop(context);
    final isTablet=Responsive.isTablet(context);
    final Map<String, dynamic> arguments =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    return Scaffold(
      appBar: AppBar(centerTitle: true,
        title: Text(
          'دیدگاه ها',
          style: TextStyle(
            color: Colors.black,
            fontSize:isDesktop?15.sp: 16.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      floatingActionButton: BlocBuilder<TokenCheckCubit, TokenCheckState>(
        builder: (context, state) {
          if (state is TokenCheckIsLog) {
            return FloatingActionButton.extended(
              onPressed: () {
                Navigator.of(context).pushNamed(
                  AddCommentScreen.screenName,
                  arguments: {'product_id': arguments['product_id']},
                );
              },
              label: Row(
                children: [
                  Text(
                    'ثبت نظر  ',
                    style: TextStyle(
                      fontFamily: 'bold',
                      fontSize:isDesktop?14.sp: 13.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(Icons.add_comment_outlined,size:30 ,),
                ],
              ),
            );
          }
          return FloatingActionButton.extended(
            onPressed: () {
              Navigator.of(context).pushNamed(AuthScreen.ScreenName);
            },
            label: Row(
              children: [
                Text(
                  'ورود به حساب کاربری  ',
                  style: TextStyle(
                    fontSize:isDesktop?14.sp: 13.sp,
                    fontWeight: FontWeight.bold,fontFamily: 'bold'
                  ),
                ),
                Icon(Icons.arrow_forward,size: 30,),
              ],
            ),
          );
        },
      ),
      body: SafeArea(
        child: BlocProvider(
          create: (context) =>
              CommentBloc(CommentRepository())
                ..add(ShowCommentEvent(arguments['product_id'].toString())),
          child: BlocBuilder<CommentBloc, CommentState>(
            builder: (context, state) {
              if (state is ShowCommentLoadingState) {
                return Center(child: CircularProgressIndicator());
              }
              if (state is ShowCommentCompletedState) {
                final commentHelper = state.commentModel.allComments!;
                return RefreshIndicator(
                  onRefresh: () async {
                    // BlocProvider.of<CommentBloc>(context).add(ShowCommentEvent(arguments['product_id']));
                    context.read<CommentBloc>().add(
                      ShowCommentEvent(arguments['product_id']),
                    );
                  },
                  child: state.commentModel.allComments!.isEmpty
                      ? Center(
                          child: Column(
                            spacing: 50.h,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset('assets/images/empty_box.png',width: isMobile?150.w:300.w,
                              height: isMobile?150.h:300.h,
                              ),
                              Text(
                                'دیدگاهی درباره این محصول وجود ندارد!',
                                style: TextStyle(fontSize: 18.sp,fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        )
                      : SizedBox(
                          width: getAllWidth(context),
                          height: getHeight(context, 0.8),
                          child: ListView.builder(
                            itemBuilder: (context, index) => Card(
                              margin: EdgeInsets.all(5.sp),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      commentHelper[index].fullname!,
                                      style: TextStyle(
                                        fontSize:isDesktop?14.sp:isTablet?14.sp: 18.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      commentHelper[index].comment!,
                                      style: TextStyle(fontSize:isDesktop?14.sp:isTablet?14.sp: 18.sp,),
                                    ),
                                    Text(
                                      commentHelper[index].date!,
                                      style: TextStyle(
                                        fontSize:isDesktop?14.sp:isTablet?14.sp: 18.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    commentHelper[index].commentReplay == null
                                        ? Text(
                                            'بدون پاسخ',
                                            style: TextStyle(
                                              fontSize:isDesktop?14.sp:isTablet?14.sp: 18.sp,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          )
                                        : RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: 'پاسخ ادمین: ',
                                                  style: TextStyle(
                                                    fontSize:isDesktop?14.sp:isTablet?14.sp: 18.sp,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: commentHelper[index]
                                                      .commentReplay!,
                                                  style: TextStyle(
                                                    fontSize:isDesktop?14.sp:isTablet?14.sp: 18.sp,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                  ],
                                ),
                              ),
                            ),
                            itemCount: commentHelper.length,
                          ),
                        ),
                );
              }
              if (state is ShowCommentErrorState) {
                return Text('data');
              }

              return SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
