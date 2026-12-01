import 'package:dartz/dartz.dart';
import '../../../models/response/course_content_list_response_model.dart';
import '../../../models/response/course_module_response_model.dart';
import '../../../models/response/course_session_link_list_response_model.dart';
import '../../../models/response/course_session_response_model.dart';
import '../../../network/api_enum.dart';

abstract class MyLearnCourseRepository {
  Future<Either<ErrorException, CourseModuleResponseModel?>> getModuleList(id);
  Future<Either<ErrorException, CourseSessionResponseModel?>> getCourseSessionList(id);
  Future<Either<ErrorException, CourseContentListResponseModel?>> getCourseSessionContentList(id);
  Future<Either<ErrorException, CourseSessionLinkListResponseModel?>> getSessionLink(courseId,sessionId);
}