import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/amount_response_model.dart';
import 'package:egmfoundation/models/response/get_currency_response_model.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:egmfoundation/network/api_enum.dart';
import 'package:egmfoundation/constants/constant_text.dart';
import 'package:egmfoundation/utils/common_extension.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:egmfoundation/models/response/phone_code_list.dart';
import 'package:egmfoundation/models/request/save_donation_request_model.dart';
import 'package:egmfoundation/models/response/save_donation_response_model.dart';
import 'package:egmfoundation/models/response/donation_cause_response_model.dart';
import 'package:egmfoundation/screens/donation_screen/domain/donation_repository.dart';

part 'donate_amount_state.dart';

@Injectable()
class DonateAmountCubit extends Cubit<DonateAmountState> {
  DonateAmountCubit(this.donationRepository) : super(DonateAmountInitial());

  final DonationRepository donationRepository;

  String selectedCountryCode = '+54';
  String indexVal = "";
  bool isVisible = false;
  bool willPopScreen = true;
  bool isOfficialReceipt = false;
  bool isTermAndCondition = false;
  List<AmountList>? amountList;

  String? userNameValidation;
  String? causeValidation;
  String? amountValidation;
  String? emailValidation;
  String? mobileValidation;
  String? addressValidation;
  String? taxNoValidation;
  String? termAndConValidation;
  String selectedCause = "";
  int? selectedCauseId = 0;
  List<DonationCauses>? donationCauses;
  List<PhoneCodeList>? phoneCodeList;
  List<CurrencyList>? currencyListVar;
  int? currencyCodeVar = 0;
  String? currencySymbolVar = "";

  void initIndVal({CurrencyList? currency}) {
    if(indexVal == currency?.currencyCode) {
      return;
    }
    if(currency != null) {
      indexVal = currency.currencyCode ?? "";
      currencySymbolVar = currency.symbol ?? "";
      currencyCodeVar = currency.currencyId;
    } else {
      indexVal = currencyListVar?.first.currencyCode ?? "";
      currencySymbolVar = currencyListVar?.first.symbol ?? "";
      currencyCodeVar = currencyListVar?.first.currencyId;
    }

    emit(CurrencyRefresh());
    if(currency != null) {
      getAmount(currencyId:currency.currencyId);
    } else {
      getAmount(currencyId: currencyListVar?.first.currencyId);
    }
  }

  void toggleVisibility() {
    isVisible = !isVisible;
    emit(DonateAmountRefresh());
  }

  void selectedCountry(String selectedValue) {
    selectedCountryCode = selectedValue;
    emit(DonateAmountRefresh());
  }

  void selectedCauseFunc(String selectedValue) {
    selectedCause = selectedValue;
    selectedCauseId = donationCauses?.firstWhere((e)=> e.title == selectedCause).id;
    emit(DonateAmountRefresh());
  }

  void selectedTermAndCondition(bool selectedValue) {
    isTermAndCondition = selectedValue;
    emit(DonateAmountRefresh());
  }

  void selectedOfficialReceipt(bool selectedValue) {
    isOfficialReceipt = selectedValue;
    emit(DonateAmountRefresh());
  }

  Future<void> getSaveDonations(
    BuildContext context,
    String amount,
    String name,
    String email,
    String mobileNumber,
    String address,
    String taxIdNumber,
    int paymentStatusId,
    String specialInstructions,
  ) async {
    emit(DonateAmountLoading());

    final requestBody = SaveDonationRequestModel(
      donationId: 0,
      paymentStatusId: paymentStatusId,
      receiptNumber: "DON-${generateRandomString(20)}",
      donarId: int.tryParse(UserSessionManager.getUserId()),
      donarName: name,
      email: email,
      countryPhoneCode: selectedCountryCode,
      contactNumber: mobileNumber,
      donationAmount: amount,
      address: address,
      currencySymbol: currencySymbolVar,
      currencyCode: indexVal,
      taxIdentificationNumber: taxIdNumber,
      donationCauseId: selectedCauseId,
      isOfficialReceiptRequired: isOfficialReceipt,
      specialInstructions: specialInstructions
    );

    final json = jsonEncode(requestBody);
    final Either<ErrorException, SaveDonationResponseModel?> donationResult =
        await donationRepository.saveDonation(json);

    donationResult.fold(
      (failure) => emit(DonationError(message: failure.message)),
      (response) => _handleResponse(response!, context),
    );
  }

  void _handleResponse(
      SaveDonationResponseModel response, BuildContext context) {
    if (response.booleanModel != null) {
      willPopScreen = false;
      emit(DonationSuccess(message: LangStrings.paymentSuccessMsg(context)));
    } else {
      emit(DonationError(message: LangStrings.somethingWrongMsg(context)));
    }
  }

  Future<bool> donationValidations(BuildContext context,
      String amount,
      String name,
      String email,
      String contact,
      String address,
      String taxIntiNumber,
      String instruction) async {
    amountValidation = _validateAmount(amount, context);
    causeValidation = selectedCause.isEmpty ? LangStrings.selectDonationCauseVali(context) : null;
    userNameValidation = name.isEmpty ? LangStrings.namePlHolder(context) : null;
    emailValidation = _validateEmail(email, context);
    mobileValidation =
        contact.isEmpty ? LangStrings.contactEmptyVali(context) : null;
    addressValidation = address.isEmpty ? LangStrings.donorAddressEmptyVali(context) : null;
    taxNoValidation = (isOfficialReceipt && taxIntiNumber.isEmpty) ? LangStrings.enterTaxIDNumber(context) : null;
    termAndConValidation = !isTermAndCondition ? LangStrings.selectTermsAndConditionsVali(context) : null;

    if(!isTermAndCondition) {
      emit(TermsAndConditionVali());
    } else {
      emit(DonationValidation());
    }
    return _isValid();
  }

  String? _validateAmount(String amount, BuildContext context) {
    if (amount.isEmpty) return LangStrings.amountEmptyVali(context);
    if (amount == "0") return LangStrings.amountZeroVali(context);
    return null;
  }

  String? _validateEmail(String email, BuildContext context) {
    if (email.isEmpty) return LangStrings.emailEmptyVali(context);
    if (!emailRegex.hasMatch(email)) {
      return LangStrings.emailPatternVali(context);
    }
    return null;
  }

  bool _isValid() {
    return [
      userNameValidation,
      causeValidation,
      amountValidation,
      emailValidation,
      mobileValidation,
      addressValidation,
      taxNoValidation,
      termAndConValidation
    ].every((validation) => validation == null);
  }

  Future<void> getPhoneCode() async {
    emit(DonateAmountCodeLoad());

    final Either<ErrorException, PhoneCodeResponseModel?> result =
        await donationRepository.getCode();
    result.fold(
      (failure) => emit(DonationError(message: failure.message)),
      (response) => _phoneCodeRes(response!),
    );
  }

  void _phoneCodeRes(PhoneCodeResponseModel response) {
    phoneCodeList = response.phoneCodeList;
    emit(DonateAmountCodeSuccess());
  }

  Future<void> getCauseData() async {
    final Either<ErrorException, DonationCauseResponseModel?> result =
    await donationRepository.getDonationCauses();
    result.fold(
          (failure) => emit(DonationError(message: failure.message)),
          (response) => _causeRes(response!),
    );
  }

  void _causeRes(DonationCauseResponseModel response) {
    donationCauses = response.donationCauses;
    emit(DonateAmountCodeSuccess());
  }

  List<String> getCauses(){
    List<String> names = donationCauses?.map((e) => e.title).cast<String>().toList() ?? [];
    return names;
  }

  Future<void> getCurrency() async {
    emit(GetCurrencyLoading());
    final Either<ErrorException, GetCurrencyResponseModel?> currencyRes =
    await donationRepository.getCurrency();
    currencyRes.fold((failure) => emit(GetCurrencyError(message: failure.message)),
            (response) => handleRes(response!));
  }

  handleRes(GetCurrencyResponseModel currencyList) {
    currencyListVar = currencyList.currencyListObject?.currencyList;
    currencyCodeVar = currencyList.currencyListObject?.currencyList?.first.currencyId;
    indexVal = currencyList.currencyListObject?.currencyList?.first.currencyCode ?? "";
    currencySymbolVar = currencyList.currencyListObject?.currencyList?.first.symbol ?? "";
    getAmount(currencyId: currencyCodeVar, currencyCode: indexVal);
    emit(GetCurrencySuccess());
  }

  Future<void> getAmount({int? currencyId, String? currencyCode}) async {
    emit(GetAmountLoading());
    final Either<ErrorException, AmountResponseModel?> amountRes =
    await donationRepository.getAmount(currencyCode: currencyId);
    amountRes.fold((failure) => emit(GetAmountError(message: failure.message)), (response) => handleAmountRes(response!));
  }

  handleAmountRes(AmountResponseModel amountListVar) {
    amountList = amountListVar.amountList;
    emit(GetAmountSuccess());
  }
}
