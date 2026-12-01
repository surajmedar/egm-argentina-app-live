import 'package:dartz/dartz.dart';
import '../../../models/response/children_list_response_model.dart';
import '../../../models/response/common_response_model.dart';
import '../../../models/response/event_list_response_model.dart';
import '../../../models/response/phone_code_list.dart';
import '../../../models/response/school_list_response_model.dart';
import '../../../network/api_enum.dart';

abstract class TeacherRegistrationRepository {
  Future<Either<ErrorException, EventListResponseModel?>> getEventList();
  Future<Either<ErrorException, ChildrenListResponseModel?>> getChildrenList();
  Future<Either<ErrorException, SchoolListResponseModel?>> getSchoolList();
  Future<Either<ErrorException, CommonResponseModel?>> saveTeacher(request);
  Future<Either<ErrorException, CommonResponseModel?>> saveEvent(request);
  Future<Either<ErrorException, PhoneCodeResponseModel?>> getCode();
}