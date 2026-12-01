part of 'online_course_detail_cubit.dart';


sealed class OnlineCourseDetailState {}

final class OnlineCourseDetailInitial extends OnlineCourseDetailState {}
final class OnlineCourseDetailLoading extends OnlineCourseDetailState {}
final class OnlineCourseDetailSuccess extends OnlineCourseDetailState {}
final class OnlineCourseDetailError extends OnlineCourseDetailState {
  final String? message;
  OnlineCourseDetailError({this.message});
}

final class OnlineCourseDetailCustom extends OnlineCourseDetailState {}
final class OnlineCourseDetailLoad extends OnlineCourseDetailState {}
final class OnlineCourseDetailAchieve extends OnlineCourseDetailState {}
