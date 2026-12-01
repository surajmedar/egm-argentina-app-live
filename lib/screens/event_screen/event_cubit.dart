import 'package:dartz/dartz.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/response/event_detail_response_model.dart';
import '../../models/response/event_response_model.dart';
import '../../network/api_enum.dart';
import 'domain/event_repository.dart';

part 'event_state.dart';

@Injectable()
class EventCubit extends Cubit<EventState> {
  EventCubit(this.repository) : super(EventInitial());
  final EventRepository repository;
  StoreEventDetails? storeEventDetails;
  List<ListOfEvent>? eventList;

  List<bool> courseToggles = [];
  List<bool> objectiveToggles = [];

  Future<void> getEventData() async {
    emit(EventLoading());
    final Either<ErrorException, EventStoreResponseModel?> eventDetailResult =
        await repository.eventData(UserSessionManager.getStoreId());
    eventDetailResult.fold(
      (failure) => emit(EventError(message: failure.message)),
      (response) => _handleEventDetailResponse(response!),
    );
  }

  void _handleEventDetailResponse(EventStoreResponseModel response) {
    if (response.result != null) {
      storeEventDetails = response.storeEventDetails;
      emit(EventSuccess());
    } else {
      emit(EventError(message: response.message));
    }
  }

  Future<void> getEventList() async {
    emit(EventLoading());
    final Either<ErrorException, EventResponseModel?> eventListResult =
        await repository.eventList(UserSessionManager.getStoreId());
    eventListResult.fold(
      (failure) => emit(EventError(message: failure.message)),
      (response) => _handleEventListResponse(response!),
    );
  }

  void _handleEventListResponse(EventResponseModel response) {
    if (response.result != null) {
      eventList = response.eventList?.eventList;
      courseToggles = List<bool>.filled(eventList?.length ?? 0, false);
      objectiveToggles = List<bool>.filled(eventList?.length ?? 0, false);
      emit(EventSuccess());
    } else {
      emit(EventError(message: response.message));
    }
  }

  toggleButton(int index) {
    courseToggles[index] = !courseToggles[index];
    emit(EventToggle());
  }

  objectiveButton(int index) {
    objectiveToggles[index] = !objectiveToggles[index];
    emit(EventToggle());
  }
}
