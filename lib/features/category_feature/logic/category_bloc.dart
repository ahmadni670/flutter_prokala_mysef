import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:prokala_myself/features/category_feature/model/all_category_model.dart';
import 'package:prokala_myself/features/category_feature/model/category_model.dart';
import 'package:prokala_myself/features/category_feature/services/category_repository.dart';
import 'package:prokala_myself/features/public_features/error/error_exception.dart';
import 'package:prokala_myself/features/public_features/error/error_message_class.dart';

part 'category_event.dart';
part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryRepository repository;
  CategoryBloc(this.repository) : super(CategoryInitial()) {
    on<CategoryEvent>((event, emit) async {
      emit(CategoryLoadingState());
      try{
        CategoryModel categoryModel=await repository.fetchCategory();
        emit(CategoryCompletedState(categoryModel
        ));
      }
      on DioException catch(e){
      emit(CategoryErrorState(ErrorMessageClass(ErrorExceptions().fromError(e))));
      }
    });
    ///all category
    on<CallAllCategoryEvent>((event, emit) async {
      emit(CategoryLoadingState());
      try{
        AllCategoryModel allCategoryModel=await repository.fetchAllCategory(event.id);
            emit(AllCategoryCompletedState(allCategoryModel));
      }
      on DioException catch(e){
      emit(CategoryErrorState(ErrorMessageClass(ErrorExceptions().fromError(e))));
      }
    });
  }
}
