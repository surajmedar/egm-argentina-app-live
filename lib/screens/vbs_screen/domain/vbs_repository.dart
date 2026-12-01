import 'package:dartz/dartz.dart';

import '../../../models/response/vbs_banner_response_model.dart';
import '../../../models/response/vbs_category_response_model.dart';
import '../../../models/response/vbs_response_model.dart';
import '../../../network/api_enum.dart';

abstract class VbsRepository {
  Future<Either<ErrorException, VbsResponseModel?>> getVbs(id);
  Future<Either<ErrorException, VbsBannerResponseModel?>> getVbsBanner(id);
  Future<Either<ErrorException, VbsCategoryResponseModel?>> getVbsCategory(id);
}