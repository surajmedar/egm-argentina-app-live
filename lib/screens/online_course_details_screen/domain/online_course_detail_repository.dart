import 'package:dartz/dartz.dart';
import '../../../models/response/add_address_response_model.dart';
import '../../../models/response/course_detail_response_model.dart';
import '../../../models/response/course_module_response_model.dart';
import '../../../models/response/course_session_response_model.dart';
import '../../../models/response/course_skill_response_model.dart';
import '../../../network/api_enum.dart';

abstract class CourseDetailRepository {
  Future<Either<ErrorException, CourseDetailResponseModel?>> getCourseDetail(id);
  Future<Either<ErrorException, CourseModuleResponseModel?>> getModuleList(id);
  Future<Either<ErrorException, CourseSkillResponseModel?>> getSkillList(id);
  Future<Either<ErrorException, CourseSessionResponseModel?>> getCourseSessionList(id);
  Future<Either<ErrorException, AddAddressResponseModel?>> saveCourse(request);
}