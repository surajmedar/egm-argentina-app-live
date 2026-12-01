import 'package:dartz/dartz.dart';
import '../../../models/response/course_response_model.dart';
import '../../../network/api_enum.dart';

abstract class OnlineCourseRepository {
  Future<Either<ErrorException, CourseResponseModel?>> onlineCourseData(json);
}