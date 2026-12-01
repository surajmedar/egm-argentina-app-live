import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../models/response/event_detail_response_model.dart';
import '../../../models/response/event_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/event_repository.dart';

@Singleton(as: EventRepository)
class EventRepositoryImpl implements EventRepository {
  @override
  Future<Either<ErrorException, EventStoreResponseModel?>> eventData(id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.eventDetail}$id", dataProcess: "1");
      final responseData = EventStoreResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, EventResponseModel?>> eventList(id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.eventList}$id", dataProcess: "1");
      final responseData = EventResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}
