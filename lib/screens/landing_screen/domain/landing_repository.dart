import 'package:dartz/dartz.dart';
import 'package:egmfoundation/network/api_enum.dart';
import '../../../models/response/menu_list_response_model.dart';
import '../../../models/response/store_response_model.dart';

abstract class LandingRepository {
  Future<Either<ErrorException, StoreResponseModel?>> getStoreData(id);
  Future<Either<ErrorException, MenuListResponseModel?>> getMenuList(id);
}