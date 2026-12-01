import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/common_response_model.dart';
import 'package:egmfoundation/models/response/events_list_response_model.dart';
import 'package:egmfoundation/models/response/phone_code_list.dart';
import 'package:egmfoundation/models/response/registered_event_list_response_model.dart';
import '../../../network/api_enum.dart';

abstract class EventListRepository {
  Future<Either<ErrorException, EventsListResponseModel?>> getEventList();
  Future<Either<ErrorException, PhoneCodeResponseModel?>> getCode();
  Future<Either<ErrorException, CommonResponseModel?>> saveEventRegistration(request);
  Future<Either<ErrorException, RegisteredEventListResponseModel?>> getRegisteredEventList(userId);
}