part of 'teacher_registration_cubit.dart';

@immutable
sealed class TeacherRegistrationState {}

final class TeacherRegistrationInitial extends TeacherRegistrationState {}
final class TeacherRegistrationLoading extends TeacherRegistrationState {}
final class TeacherRegistrationSuccess extends TeacherRegistrationState {}
final class TeacherRegistrationError extends TeacherRegistrationState {
  final String? message;
  TeacherRegistrationError({this.message});
}
final class TeacherRegistrationRefresh extends TeacherRegistrationState {}
final class TeacherRegistrationValidate extends TeacherRegistrationState {}
final class TeacherRegistrationTeacherReg extends TeacherRegistrationState {}
final class TeacherRegistrationEventEnroll extends TeacherRegistrationState {}
final class TeacherRegistrationTeacherRegLoad extends TeacherRegistrationState {}
final class TeacherRegistrationEventLoad extends TeacherRegistrationState {}
final class TeacherRegistrationEventCodeLoad extends TeacherRegistrationState {}
final class TeacherRegistrationEventCodeSuccess extends TeacherRegistrationState {}
