import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/blog_detail_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/blog_detail_repository.dart';

@Singleton(as: BlogDetailRepository)
class BlogDetailRepositoryImpl implements BlogDetailRepository {
  @override
  Future<Either<ErrorException, BlogDetailResponseModel?>> getBlogDetail(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.blogDetailApi}$id", dataProcess: "1");
      final responseData = BlogDetailResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}