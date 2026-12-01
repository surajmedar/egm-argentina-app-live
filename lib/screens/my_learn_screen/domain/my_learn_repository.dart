import 'package:dartz/dartz.dart';
import '../../../models/response/course_response_model.dart';
import '../../../models/response/product_response_model.dart';
import '../../../network/api_enum.dart';

abstract class MyLearnRepository {
  Future<Either<ErrorException, CourseResponseModel?>> courseData(id);
  Future<Either<ErrorException, ProductResponseModel?>> productData(id);
}