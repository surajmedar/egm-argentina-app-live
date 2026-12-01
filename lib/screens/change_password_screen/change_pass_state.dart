part of 'change_pass_cubit.dart';

@immutable
sealed class ChangePassState {}

final class ChangePassInitial extends ChangePassState {}
final class ChangePassLoading extends ChangePassState {}
final class ChangePassSuccess extends ChangePassState {}
final class ChangePassError extends ChangePassState {
  final String? message;
  ChangePassError({this.message});
}
final class ChangePassValidation extends ChangePassState {}
final class PassNotMatched extends ChangePassState {}
