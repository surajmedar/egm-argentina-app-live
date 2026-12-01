import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/cart_delete_response_model.dart';
import '../../../models/response/phone_code_list.dart';
import '../../../models/response/profile_response_model.dart';
import '../../../models/response/user_detail_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/edit_profile_repository.dart';

@Singleton(as: EditProfileRepository)
class EditProfileRepositoryImpl implements EditProfileRepository {
  @override
  Future<Either<ErrorException, ProfileResponseModel?>> getProfile(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.getProfileDataApi}$id", dataProcess: "1");
      final responseData = ProfileResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CartDeleteResponseModel?>> updateProfile(request) async {
    try {
      final response = await ApiHelper().apiPost(url: APIUrl.saveProfile, json: request, dataProcess: "3");
      final responseData = CartDeleteResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, PhoneCodeResponseModel?>> getCode() async {
    try {
      final response = await ApiHelper().apiGet(url: APIUrl.getPhoneCode, dataProcess: "1");
      final responseData = PhoneCodeResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
  @override
  Future<Either<ErrorException, UserDetailResponseModel?>> getUserDetailLogin(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.userDetailApi}$id", dataProcess: "1");
      final responseData = UserDetailResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}