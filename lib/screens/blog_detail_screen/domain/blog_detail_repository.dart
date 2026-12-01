import 'package:dartz/dartz.dart';
import 'package:egmfoundation/network/api_enum.dart';
import 'package:egmfoundation/models/response/blog_detail_response_model.dart';

abstract class BlogDetailRepository {
  Future<Either<ErrorException, BlogDetailResponseModel?>> getBlogDetail(id);
}