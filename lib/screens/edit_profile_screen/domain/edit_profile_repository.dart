import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/profile_response_model.dart';
import '../../../models/response/cart_delete_response_model.dart';
import '../../../models/response/phone_code_list.dart';
import '../../../models/response/user_detail_response_model.dart';
import '../../../network/api_enum.dart';

abstract class EditProfileRepository {
  Future<Either<ErrorException, ProfileResponseModel?>> getProfile(id);
  Future<Either<ErrorException, PhoneCodeResponseModel?>> getCode();
  Future<Either<ErrorException, CartDeleteResponseModel?>> updateProfile(request);
  Future<Either<ErrorException, UserDetailResponseModel?>> getUserDetailLogin(id);
}