import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/add_address_response_model.dart';
import '../../../models/response/course_detail_response_model.dart';
import '../../../models/response/course_module_response_model.dart';
import '../../../models/response/course_session_response_model.dart';
import '../../../models/response/course_skill_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/online_course_detail_repository.dart';

@Singleton(as: CourseDetailRepository)
class CourseDetailRepositoryImpl implements CourseDetailRepository {
  @override
  Future<Either<ErrorException, CourseDetailResponseModel?>> getCourseDetail(
      id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.courseDetailApi}$id", dataProcess: "1");
      final responseData = CourseDetailResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CourseModuleResponseModel?>> getModuleList(
      id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.onlineModuleListApi}$id", dataProcess: "1");
      final responseData = CourseModuleResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CourseSkillResponseModel?>> getSkillList(
      id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.onlineSkillListApi}$id", dataProcess: "1");
      final responseData = CourseSkillResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CourseSessionResponseModel?>>
      getCourseSessionList(id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.onlineSessionListApi}$id", dataProcess: "1");
      final responseData = CourseSessionResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, AddAddressResponseModel?>> saveCourse(
      request) async {
    try {
      final response = await ApiHelper().apiPost(
          url: APIUrl.saveDigitalCourseApi, json: request, dataProcess: "2");
      final responseData = AddAddressResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}
