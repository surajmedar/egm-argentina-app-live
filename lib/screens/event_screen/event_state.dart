part of 'event_cubit.dart';

sealed class EventState {}

final class EventInitial extends EventState {}
final class EventLoading extends EventState {}
final class EventSuccess extends EventState {}
final class EventError extends EventState {
  final String? message;
  EventError({this.message});
}
final class EventToggle extends EventState {}
