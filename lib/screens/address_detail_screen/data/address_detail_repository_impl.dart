import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/address_detail_repository.dart';
import '../../../models/response/address_detail_response_model.dart';

@Singleton(as: AddressDetailRepository)
class AddressDetailRepositoryImpl implements AddressDetailRepository {
  @override
  Future<Either<ErrorException, AddressDetailResponseModel?>> getAddressDetail(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.getAddressDetail}$id", dataProcess: "1");
      final responseData = AddressDetailResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}