part of 'new_password_cubit.dart';

sealed class NewPasswordState {}

final class NewPasswordInitial extends NewPasswordState {}
final class NewPasswordLoading extends NewPasswordState {}
final class NewPasswordSuccess extends NewPasswordState {}
final class NewPasswordError extends NewPasswordState {
  final String? message;
  NewPasswordError({this.message});
}
final class NewPasswordVal extends NewPasswordState {}
final class NewPasswordNotMatch extends NewPasswordState {}
