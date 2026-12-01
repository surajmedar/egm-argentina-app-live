import 'package:dartz/dartz.dart';
import '../../../models/response/event_detail_response_model.dart';
import '../../../models/response/event_response_model.dart';
import '../../../network/api_enum.dart';

abstract class EventRepository {
  Future<Either<ErrorException, EventStoreResponseModel?>> eventData(id);
  Future<Either<ErrorException, EventResponseModel?>> eventList(id);
}