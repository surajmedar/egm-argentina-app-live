import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/course_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/online_course_repository.dart';

@Singleton(as: OnlineCourseRepository)
class OnlineCourseImpl implements OnlineCourseRepository {
  @override
  Future<Either<ErrorException, CourseResponseModel?>> onlineCourseData(
      json) async {
    try {
      final response = await ApiHelper()
          .apiPost(
          url: APIUrl.onlineCourseApi,
          json: json,
          dataProcess: "2");
      final responseData = CourseResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}
