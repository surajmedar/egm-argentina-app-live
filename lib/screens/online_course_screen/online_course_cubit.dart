import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/course_response_model.dart';
import 'package:egmfoundation/screens/online_course_screen/domain/online_course_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/request/course_request_model.dart';
import '../../network/api_enum.dart';

part 'online_course_state.dart';

@Injectable()
class OnlineCourseCubit extends Cubit<OnlineCourseState> {
  OnlineCourseCubit(this.onlineCourseRepository) : super(OnlineCourseInitial());
  final OnlineCourseRepository onlineCourseRepository;
  List<ListCourse>? listCourse;

  Future<void> getOnlineCourse() async {
    emit(OnlineCourseLoading());
    final courseRequest = CourseRequestModel(
        isSearch: true,
        pageIndex: 0,
        pageSize: 0,
        sortColumn: "",
        sortOrder: "",
        where: Where(groupOp: "", rules: [Rules(field: "", op: "", data: "")]));
    final json = jsonEncode(courseRequest);
    final Either<ErrorException, CourseResponseModel?> onlineCourseResult =
        await onlineCourseRepository.onlineCourseData(json);

    onlineCourseResult.fold(
      (failure) {
        emit(OnlineCourseError(message: failure.message));
      },
      (response) => _handleProductsResponse(response!),
    );
  }

  void _handleProductsResponse(CourseResponseModel response) {
    if (response.result != null) {
      listCourse = response.courseList?.listCourse ?? [];
      emit(OnlineCourseSuccess());
    } else {
      emit(OnlineCourseError(message: response.message ?? ""));
    }
  }
}
