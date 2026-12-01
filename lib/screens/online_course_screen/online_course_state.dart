part of 'online_course_cubit.dart';

sealed class OnlineCourseState {}

final class OnlineCourseInitial extends OnlineCourseState {}
final class OnlineCourseLoading extends OnlineCourseState {}
final class OnlineCourseEmpty extends OnlineCourseState {}
final class OnlineCourseSuccess extends OnlineCourseState {}
final class OnlineCourseError extends OnlineCourseState {
  final String? message;
  OnlineCourseError({this.message});
}
