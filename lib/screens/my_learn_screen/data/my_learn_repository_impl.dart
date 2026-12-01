import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/course_response_model.dart';
import '../../../models/response/product_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/my_learn_repository.dart';

@Singleton(as: MyLearnRepository)
class MyLearnRepositoryImpl implements MyLearnRepository {
  @override
  Future<Either<ErrorException, CourseResponseModel?>> courseData(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.myLearnCourse}$id", dataProcess: "1");
      final responseData = CourseResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, ProductResponseModel?>> productData(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.myLearnProduct}$id", dataProcess: "1");
      final responseData = ProductResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}