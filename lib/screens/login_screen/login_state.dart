part of 'login_cubit.dart';

sealed class LoginState {}

final class LoginInitial extends LoginState {}
final class LoginLoading extends LoginState {}
final class LoginLoaded extends LoginState {}
final class LoginValidation extends LoginState {}
final class LoginError extends LoginState {
  final String? message;
  LoginError({this.message});
}

final class LoginSuccess extends LoginState {
  final String? message;
  LoginSuccess({this.message});
}