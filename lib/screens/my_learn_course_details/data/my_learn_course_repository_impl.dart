import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/course_content_list_response_model.dart';
import '../../../models/response/course_module_response_model.dart';
import '../../../models/response/course_session_link_list_response_model.dart';
import '../../../models/response/course_session_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/my_learn_course_repository.dart';

@Singleton(as: MyLearnCourseRepository)
class MyLearnCourseRepositoryImpl implements MyLearnCourseRepository {
  @override
  Future<Either<ErrorException, CourseModuleResponseModel?>> getModuleList(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.onlineModuleListApi}$id", dataProcess: "1");
      final responseData = CourseModuleResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CourseSessionResponseModel?>> getCourseSessionList(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.onlineSessionListApi}$id", dataProcess: "1");
      final responseData = CourseSessionResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CourseContentListResponseModel?>> getCourseSessionContentList(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.courseContentList}$id", dataProcess: "1");
      final responseData = CourseContentListResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CourseSessionLinkListResponseModel?>> getSessionLink(courseId,sessionId) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.courseContentList}$courseId/$sessionId", dataProcess: "1");
      final responseData = CourseSessionLinkListResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}