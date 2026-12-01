part of 'event_list_cubit.dart';

sealed class EventListState {}

final class EventListInitial extends EventListState {}
final class EventListLoading extends EventListState {}
final class EventListEmpty extends EventListState {}
final class EventListRefresh extends EventListState {}
final class EventListParticipantCount extends EventListState {}
final class EventListValidation extends EventListState {}
final class EventAddedSuccess extends EventListState {}
final class EventListError extends EventListState {
  final String? message;
  EventListError({this.message});
}
final class EventListSuccess extends EventListState {
  final String? message;
  EventListSuccess({this.message});
}
