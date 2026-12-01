import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../models/response/vbs_banner_response_model.dart';
import '../../../models/response/vbs_category_response_model.dart';
import '../../../models/response/vbs_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/vbs_repository.dart';

@Singleton(as: VbsRepository)
class VbsRepositoryImpl implements VbsRepository {
  @override
  Future<Either<ErrorException, VbsResponseModel?>> getVbs(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.vbs}$id", dataProcess: "1");
      if(response.data == ""){
        return Right(VbsResponseModel(message: response.statusMessage ?? ""));
      }
      final responseData = VbsResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, VbsBannerResponseModel?>> getVbsBanner(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.vbsBanner}$id", dataProcess: "1");
      final responseData = VbsBannerResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, VbsCategoryResponseModel?>> getVbsCategory(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.vbsCategory}$id", dataProcess: "1");
      final responseData = VbsCategoryResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}