part of 'landing_cubit.dart';

abstract class LandingState {}

class LandingInitial extends LandingState {}
class LandingLoading extends LandingState {}
class LandingSuccess extends LandingState {
  final String? message;
  LandingSuccess({this.message});
}
class LandingFailure extends LandingState {
  final String? message;
  LandingFailure({this.message});
}

