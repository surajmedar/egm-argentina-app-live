import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/children_list_response_model.dart';
import '../../../models/response/common_response_model.dart';
import '../../../models/response/event_list_response_model.dart';
import '../../../models/response/phone_code_list.dart';
import '../../../models/response/school_list_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import 'package:egmfoundation/screens/teacher_registration_form/domain/teacher_registration_repository.dart';

@Singleton(as: TeacherRegistrationRepository)
class TeacherRegistrationRepositoryImpl implements TeacherRegistrationRepository {
  @override
  Future<Either<ErrorException, EventListResponseModel?>> getEventList() async {
    try {
      final response = await ApiHelper().apiGet(url: APIUrl.eventSelectList, dataProcess: "1");
      final responseData = EventListResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, ChildrenListResponseModel?>> getChildrenList() async {
    try {
      final response = await ApiHelper().apiGet(url: APIUrl.childrenList, dataProcess: "1");
      final responseData = ChildrenListResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, SchoolListResponseModel?>> getSchoolList() async {
    try {
      final response = await ApiHelper().apiGet(url: APIUrl.schoolList, dataProcess: "1");
      final responseData = SchoolListResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CommonResponseModel?>> saveTeacher(request) async {
    try {
      final response = await ApiHelper().apiPost(url: APIUrl.saveTeacher, json: request, dataProcess: "2");
      final responseData = CommonResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CommonResponseModel?>> saveEvent(request) async {
    try {
      final response = await ApiHelper().apiPost(url: APIUrl.saveEvent, json: request, dataProcess: "2");
      final responseData = CommonResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, PhoneCodeResponseModel?>> getCode() async {
    try {
      final response = await ApiHelper().apiGet(url: APIUrl.getPhoneCode, dataProcess: "1");
      final responseData = PhoneCodeResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}