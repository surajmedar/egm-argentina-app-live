import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/add_address_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/online_course_checkout_repository.dart';

@Singleton(as: OnlineCourseCheckoutRepository)
class OnlineCourseCheckoutRepositoryImpl implements OnlineCourseCheckoutRepository {
  @override
  Future<Either<ErrorException, AddAddressResponseModel?>> saveCourse(request) async {
    try {
      final response = await ApiHelper().apiPost(
          url: APIUrl.saveCourseOrderApi,
          json: request,
          dataProcess: "2");
      final responseData = AddAddressResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}