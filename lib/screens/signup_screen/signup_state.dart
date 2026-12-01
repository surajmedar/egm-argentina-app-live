part of 'signup_cubit.dart';

sealed class SignupState {}

final class SignupInitial extends SignupState {}
final class SignupLoading extends SignupState {}
final class SignupLoaded extends SignupState {}
final class SignupValidation extends SignupState {}
final class SignupError extends SignupState {
  final String? message;
  SignupError({this.message});
}
final class SignupSuccess extends SignupState {
  final String? message;
  SignupSuccess({this.message});
}