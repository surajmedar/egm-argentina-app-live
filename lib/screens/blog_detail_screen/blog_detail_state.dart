part of 'blog_detail_cubit.dart';

sealed class BlogDetailState {}

final class BlogDetailInitial extends BlogDetailState {}
final class BlogDetailLoading extends BlogDetailState {}
final class BlogDetailSuccess extends BlogDetailState {
  final BlogDetailResponseModel blogDetail;

  BlogDetailSuccess(this.blogDetail);
}
final class BlogDetailError extends BlogDetailState {
  final String? message;
  BlogDetailError({this.message});
}
