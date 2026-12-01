import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/common_response_model.dart';
import '../../../models/response/phone_code_list.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/contact_us_repository.dart';

@Singleton(as: ContactUsRepository)
class ContactUsRepositoryImpl implements ContactUsRepository {
  @override
  Future<Either<ErrorException, CommonResponseModel?>> saveContact(
      request) async {
    try {
      final response = await ApiHelper()
          .apiPost(url: APIUrl.saveContact, json: request, dataProcess: "2");
      final responseData = CommonResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, PhoneCodeResponseModel?>> getCode() async {
    try {
      final response = await ApiHelper().apiGet(
          url: APIUrl.getPhoneCode,
          dataProcess: "1");
      final responseData = PhoneCodeResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}