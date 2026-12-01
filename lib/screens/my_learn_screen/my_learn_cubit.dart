import 'package:dartz/dartz.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/response/course_response_model.dart';
import '../../models/response/product_response_model.dart';
import '../../network/api_enum.dart';
import 'domain/my_learn_repository.dart';

part 'my_learn_state.dart';

@Injectable()
class MyLearnCubit extends Cubit<MyLearnState> {
  MyLearnCubit(this.repository) : super(MyLearnInitial());
  final MyLearnRepository repository;
  List<ListCourse>? listCourse;
  List<ProductList>? allProductList;

  Future<void> getCourseData() async {
    emit(MyLearnLoading());
    final Either<ErrorException, CourseResponseModel?> onlineCourseResult = await repository.courseData(UserSessionManager.getUserId());

    onlineCourseResult.fold(
          (failure) => emit(MyLearnError(message: failure.message)),
          (response) => _handleCourseResponse(response!),
    );
  }
  void _handleCourseResponse(CourseResponseModel response) {
    if (response.result != null) {
      listCourse = response.courseList?.listCourse ?? [];
      emit(MyLearnSuccess());
    }else{
      emit(MyLearnError(message: response.message ?? ""));
    }
  }



  Future<void> getProducts() async {
    emit(MyLearnLoading());
    final Either<ErrorException, ProductResponseModel?> storeResult = await repository.productData(UserSessionManager.getUserId());
    storeResult.fold(
          (failure) => emit(MyLearnError(message: failure.message)),
          (response) => _handleProResponse(response!),
    );
  }

  void _handleProResponse(ProductResponseModel response) {
    if (response.result != null) {
      allProductList = response.productListModel?.productList;
      emit(MyLearnSuccess());
    }
  }
}
