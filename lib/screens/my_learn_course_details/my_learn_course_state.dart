part of 'my_learn_course_cubit.dart';

sealed class MyLearnCourseState {}

final class MyLearnCourseInitial extends MyLearnCourseState {}
final class MyLearnCourseLoading extends MyLearnCourseState {}
final class MyLearnCourseLoaded extends MyLearnCourseState {}
final class MyLearnCourseSuccess extends MyLearnCourseState {}
final class MyLearnCourseError extends MyLearnCourseState {
  final String? message;
  MyLearnCourseError({this.message});
}
