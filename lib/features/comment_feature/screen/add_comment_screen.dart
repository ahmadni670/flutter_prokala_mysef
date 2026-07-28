import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prokala_myself/const/shape/media_query.dart';
import 'package:prokala_myself/features/authication_features/widget/TextFormFieldMobileWidget.dart';
import 'package:prokala_myself/features/comment_feature/logic/bloc/comment_bloc.dart';
import 'package:prokala_myself/features/comment_feature/services/comment_repository.dart';
import 'package:prokala_myself/features/public_features/widget/snack_bar_widget.dart';
import 'package:prokala_myself/features/public_features/widget/textformfield_multy_line.dart';

import '../../../const/responsive.dart';

class AddCommentScreen extends StatefulWidget {
  const AddCommentScreen({super.key});

  static const String screenName = '/add_comment_screen';

  @override
  State<AddCommentScreen> createState() => _AddCommentScreenState();

}

class _AddCommentScreenState extends State<AddCommentScreen> {
  final TextEditingController _controller = TextEditingController();
  final commentKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile=Responsive.isMobile(context);
    final isDesktop=Responsive.isDesktop(context);
    final isTablet=Responsive.isTablet(context);
    final Map<String, dynamic> arguments =
    ModalRoute
        .of(context)!
        .settings
        .arguments as Map<String, dynamic>;
    return Form(
      key: commentKey,
      child: Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              spacing: 20.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ثبت دیدگاه  ',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                BlocProvider(
                  create: (context) => CommentBloc(CommentRepository()),
                  child: BlocConsumer<CommentBloc, CommentState>(
                    builder: (context, state) {
                      if (state is AddCommentLoadingState) {
                        return CircularProgressIndicator();
                      }
                      return Column(
                        children: [
                          TextFormFieldMultiLine(minLine: 6,
                              maxLine: 8,
                              labelText: 'دیدگاه',
                              textInputAction: TextInputAction.done,
                              textInputType: TextInputType.text,
                              floatingLabelBehavior: FloatingLabelBehavior.auto,
                              controller: _controller,
                              icon: Icon(Icons.edit)),
                          SizedBox(height: 60.h,),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(fixedSize:isMobile? Size(
                                getWidth(context, 0.9), 45.h): Size(
                                getWidth(context, 0.6), 75.h)
                            ),
                            onPressed: () {
                              if (commentKey.currentState!.validate()) {
                                BlocProvider.of<CommentBloc>(context).add(
                                    AddCommentEvent(
                                        _controller.text.toString(),
                                        arguments['product_id'].toString()));
                              }
                            },
                            child: Text(
                              'ثبت دیدگاه', style: TextStyle(fontSize: 18.sp),),
                          ),
                        ],
                      );
                    },
                    listener: (context, state) {
                      if (state is AddCommentCompletedState) {
                        getSnackBarWidget(
                          context,
                          'نظر با موفقیت ثبت شد.',
                          Colors.green,
                        );
                        Navigator.pop(context);
                      }
                      if (state is AddCommentErrorState) {
                        getSnackBarWidget(
                          context,
                          state.errorMessage.errorMsg!,
                          Colors.red,
                        );
                        Navigator.pop(context);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
