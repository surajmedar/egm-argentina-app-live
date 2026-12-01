import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/amount_response_model.dart';
import 'package:egmfoundation/models/response/donation_cause_response_model.dart';
import 'package:egmfoundation/models/response/donation_response_model.dart';
import 'package:egmfoundation/models/response/get_currency_response_model.dart';
import 'package:egmfoundation/models/response/save_donation_response_model.dart';
import '../../../models/response/phone_code_list.dart';
import '../../../network/api_enum.dart';

abstract class DonationRepository {
  Future<Either<ErrorException, DonationResponseModel?>> donationData(request);
  Future<Either<ErrorException, SaveDonationResponseModel?>> saveDonation(request);
  Future<Either<ErrorException, PhoneCodeResponseModel?>> getCode();
  Future<Either<ErrorException, DonationCauseResponseModel?>> getDonationCauses();
  Future<Either<ErrorException, GetCurrencyResponseModel?>> getCurrency();
  Future<Either<ErrorException, AmountResponseModel?>> getAmount({int? currencyCode});
}