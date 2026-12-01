import 'package:dartz/dartz.dart';
import 'package:egmfoundation/network/api_dio_error.dart';
import 'package:egmfoundation/network/api_enum.dart';
import 'package:egmfoundation/network/api_service.dart';
import 'package:egmfoundation/network/constants.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/menu_list_response_model.dart';
import '../../../models/response/store_response_model.dart';
import '../domain/landing_repository.dart';

@Singleton(as: LandingRepository)
class LandingRepositoryImpl implements LandingRepository {
  @override
  Future<Either<ErrorException, StoreResponseModel?>> getStoreData(id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.storeDataApi}$id", dataProcess: "1");
      final responseData = StoreResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, MenuListResponseModel?>> getMenuList(id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.menuListApi}$id", dataProcess: "1");
      final responseData = MenuListResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}