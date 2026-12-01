import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/common_response_model.dart';
import 'package:egmfoundation/models/response/phone_code_list.dart';
import 'package:egmfoundation/models/response/registered_event_list_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import 'package:injectable/injectable.dart';
import 'package:egmfoundation/models/response/events_list_response_model.dart';
import 'package:egmfoundation/screens/event_list_screen/domain/event_list_repository.dart';

@Singleton(as: EventListRepository)
class EventListRepositoryImpl implements EventListRepository {
  @override
  Future<Either<ErrorException, EventsListResponseModel?>> getEventList() async {
    try {
      final response = await ApiHelper().apiGet(
          url: APIUrl.getEventListApi,
          dataProcess: "1");
      final responseData = EventsListResponseModel.fromJson(response.data);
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

  @override
  Future<Either<ErrorException, CommonResponseModel?>> saveEventRegistration(request) async {
    try {
      final response = await ApiHelper()
          .apiPost(url: APIUrl.getSaveEventRegistrationApi, json: request, dataProcess: "2");
      final responseData = CommonResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, RegisteredEventListResponseModel?>> getRegisteredEventList(userId) async {
    try {
      final response = await ApiHelper().apiGet(
          url: "${APIUrl.getUserEventRegistrationListApi}$userId",
          dataProcess: "1");
      final responseData = RegisteredEventListResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}