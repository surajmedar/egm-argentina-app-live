import 'package:dartz/dartz.dart';
import 'package:egmfoundation/screens/my_learn_course_details/domain/my_learn_course_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/response/course_content_list_response_model.dart';
import '../../models/response/course_module_response_model.dart';
import '../../models/response/course_session_link_list_response_model.dart';
import '../../models/response/course_session_response_model.dart';
import '../../network/api_enum.dart';

part 'my_learn_course_state.dart';

@Injectable()
class MyLearnCourseCubit extends Cubit<MyLearnCourseState> {
  MyLearnCourseCubit(this.repository) : super(MyLearnCourseInitial());
  final MyLearnCourseRepository repository;
  List<CourseListOfModule>? courseModuleList;
  List<CourseListOfSession>? courseSessionList;
  List<ContentList>? contentList;
  List<SessionLinkList>? sessionLinkList;

  int? moduleIndex = 0;
  int? randomAbcId = 0;
  int? sessionIndex = 0;
  int? collectSessionId = 0;

  Future<void> getCourseModuleList(id) async {
    emit(MyLearnCourseLoading());
    final Either<ErrorException, CourseModuleResponseModel?> storeResult =
        await repository.getModuleList(id);
    storeResult.fold(
      (failure) => emit(MyLearnCourseError(message: failure.message)),
      (response) => _handleModuleResponse(response!),
    );
  }

  void _handleModuleResponse(CourseModuleResponseModel response) {
    if (response.result != null) {
      courseModuleList = response.courseModuleList?.courseModuleList;
      emit(MyLearnCourseSuccess());
    } else {
      emit(MyLearnCourseError(message: response.message));
    }
  }

  Future<void> getCourseSessionList(id) async {
    emit(MyLearnCourseLoading());
    final Either<ErrorException, CourseSessionResponseModel?> storeResult =
        await repository.getCourseSessionList(id);
    storeResult.fold(
      (failure) => emit(MyLearnCourseError(message: failure.message)),
      (response) => _handleSessionResponse(response!),
    );
  }

  void _handleSessionResponse(CourseSessionResponseModel response) {
    if (response.result != null) {
      courseSessionList = response.courseSessionList?.courseListOfSession;
      emit(MyLearnCourseSuccess());
    } else {
      emit(MyLearnCourseError(message: response.message));
    }
  }

  Future<void> getCourseSessionContentList(id) async {
    final Either<ErrorException, CourseContentListResponseModel?> storeResult =
        await repository.getCourseSessionContentList(id);
    storeResult.fold(
      (failure) => emit(MyLearnCourseError(message: failure.message)),
      (response) => _handleCourseSessionResponse(response!),
    );
  }

  void _handleCourseSessionResponse(CourseContentListResponseModel response) {
    if (response.result != null) {
      contentList = response.courseContentList?.contentList;
      emit(MyLearnCourseSuccess());
    } else {
      emit(MyLearnCourseError(message: response.message));
    }
  }

  Future<void> getSessionLink(courseId, sessionId) async {
    emit(MyLearnCourseLoading());
    final Either<ErrorException, CourseSessionLinkListResponseModel?>
        storeResult = await repository.getSessionLink(courseId, sessionId);
    storeResult.fold(
      (failure) => emit(MyLearnCourseError(message: failure.message)),
      (response) => _handleSessionLinkResponse(response!),
    );
  }

  void _handleSessionLinkResponse(CourseSessionLinkListResponseModel response) {
    if (response.result != null) {
      sessionLinkList = response.courseSessionLinkList?.sessionLinkList;
      emit(MyLearnCourseSuccess());
    } else {
      emit(MyLearnCourseError(message: response.message));
    }
  }

  selectedModule(int value) {
    randomAbcId = value;
    emit(MyLearnCourseLoaded());
  }

  selectedSession(int value) {
    sessionIndex = value;
    emit(MyLearnCourseLoaded());
  }
}
