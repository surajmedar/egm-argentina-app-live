import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/amount_response_model.dart';
import 'package:egmfoundation/models/response/donation_cause_response_model.dart';
import 'package:egmfoundation/models/response/get_currency_response_model.dart';
import '../../../models/response/phone_code_list.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/donation_repository.dart';
import 'package:egmfoundation/models/response/donation_response_model.dart';
import 'package:egmfoundation/models/response/save_donation_response_model.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: DonationRepository)
class DonationRepositoryImpl implements DonationRepository {
  @override
  Future<Either<ErrorException, DonationResponseModel?>> donationData(request) async {
    try {
      final response = await ApiHelper().apiPost(
          url: APIUrl.donationApi,
          json: request,
          dataProcess: "2");
      final responseData = DonationResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, SaveDonationResponseModel?>> saveDonation(request) async {
    try {
      final response = await ApiHelper().apiPost(
          url: APIUrl.saveDonationApi,
          json: request,
          dataProcess: "2");
      final responseData = SaveDonationResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, PhoneCodeResponseModel?>> getCode() async {
    try {
      final response = await ApiHelper().apiGet(
          url: APIUrl.getPhoneCode,
          dataProcess: "1");
      final responseData = PhoneCodeResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, DonationCauseResponseModel?>> getDonationCauses() async {
    try {
      final response = await ApiHelper().apiGet(
          url: APIUrl.donationCausesApi,
          dataProcess: "1");
      final responseData = DonationCauseResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, GetCurrencyResponseModel?>> getCurrency() async {
    try {
      final response = await ApiHelper().apiGet(
          url: APIUrl.getCurrency,
          dataProcess: "1");
      final responseData = GetCurrencyResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, AmountResponseModel?>> getAmount({int? currencyCode}) async {
    try {
      final response = await ApiHelper().apiGet(
          url: "${APIUrl.getAmount}/$currencyCode",
          dataProcess: "1");
      final responseData = AmountResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}