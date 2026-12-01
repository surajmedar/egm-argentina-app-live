class DonationResponseModel {
  final DonationResponse? donationResponse;
  final String? errorMessage;
  final int? id;
  final String? message;
  final bool? result;

  DonationResponseModel(
      {this.donationResponse,
      this.errorMessage,
      this.id,
      this.message,
      this.result});

  factory DonationResponseModel.fromJson(Map<String, dynamic> data) =>
      _$DonationResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$DonationResponseModelToJson(this);
}

DonationResponseModel _$DonationResponseModelFromJson(
        Map<String, dynamic> json) =>
    DonationResponseModel(
      donationResponse: json['donationList'] == null
          ? null
          : DonationResponse.fromJson(
              json['donationList'] as Map<String, dynamic>),
      errorMessage: json['errorMessage'] as String?,
      id: json['id'] as int?,
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$DonationResponseModelToJson(
        DonationResponseModel instance) =>
    <String, dynamic>{
      'donationList': instance.donationResponse,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
      'id': instance.id,
      'result': instance.result,
    };

class DonationResponse {
  List<DonationList>? donationList;

  DonationResponse({this.donationList});

  factory DonationResponse.fromJson(Map<String, dynamic> data) =>
      _$DonationResponseFromJson(data);

  Map<String, dynamic> toJson() => _$DonationResponseToJson(this);
}

DonationResponse _$DonationResponseFromJson(Map<String, dynamic> json) =>
    DonationResponse(
      donationList: (json['donationList'] as List<dynamic>?)
          ?.map((e) => DonationList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DonationResponseToJson(DonationResponse instance) =>
    <String, dynamic>{
      'donationList': instance.donationList,
    };

class DonationList {
  final int? donationId;
  final String? receiptNumber;
  final int? donarId;
  final String? donarName;
  final String? email;
  final String? taxIdentificationNumber;
  final String? countryPhoneCode;
  final String? contanctNumber;
  final double? donationAmount;
  final String? address;
  final String? contanctNumberWithCode;
  final String? donationAmountWithCurrancy;
  final String? paymentStatusName;
  final int? paymentStatusId;
  final String? currencySymbol;
  final String? currencyCode;
  final String? formatedCreatedDate;
  final String? formatedModifiedDate;
  final String? donationDate;

  DonationList({
    this.donationId,
    this.receiptNumber,
    this.donarId,
    this.donarName,
    this.email,
    this.taxIdentificationNumber,
    this.countryPhoneCode,
    this.contanctNumber,
    this.donationAmount,
    this.address,
    this.contanctNumberWithCode,
    this.donationAmountWithCurrancy,
    this.paymentStatusName,
    this.paymentStatusId,
    this.currencySymbol,
    this.currencyCode,
    this.formatedCreatedDate,
    this.formatedModifiedDate,
    this.donationDate
  });

  factory DonationList.fromJson(Map<String, dynamic> data) =>
      _$DonationListFromJson(data);

  Map<String, dynamic> toJson() => _$DonationListToJson(this);
}

DonationList _$DonationListFromJson(Map<String, dynamic> json) => DonationList(
      donationId: json['donationId'] as int?,
      receiptNumber: json['receiptNumber'] as String?,
      donarId: json['donarId'] as int?,
      donarName: json['donarName'] as String?,
      email: json['email'] as String?,
      taxIdentificationNumber: json['taxIdentificationNumber'] as String?,
      countryPhoneCode: json['countryPhoneCode'] as String?,
      contanctNumber: json['contanctNumber'] as String?,
      donationAmount: json['donationAmount'] as double?,
      address: json['address'] as String?,
      contanctNumberWithCode: json['contanctNumberWithCode'] as String?,
      donationAmountWithCurrancy: json['donationAmountWithCurrancy'] as String?,
      paymentStatusName: json['paymentStatusName'] as String?,
      paymentStatusId: json['paymentStatusId'] as int?,
      currencySymbol: json['currencySymbol'] as String?,
      currencyCode: json['currencyCode'] as String?,
      formatedCreatedDate: json['formatedCreatedDate'] as String?,
      formatedModifiedDate: json['formatedModifiedDate'] as String?,
    donationDate: json['donationDate'] as String?
    );

Map<String, dynamic> _$DonationListToJson(DonationList instance) =>
    <String, dynamic>{
      'donationId': instance.donationId,
      'receiptNumber': instance.receiptNumber,
      'donarId': instance.donarId,
      'donarName': instance.donarName,
      'email': instance.email,
      'taxIdentificationNumber': instance.taxIdentificationNumber,
      'countryPhoneCode': instance.countryPhoneCode,
      'contanctNumber': instance.contanctNumber,
      'donationAmount': instance.donationAmount,
      'address': instance.address,
      'contanctNumberWithCode': instance.contanctNumberWithCode,
      'donationAmountWithCurrancy': instance.donationAmountWithCurrancy,
      'paymentStatusName': instance.paymentStatusName,
      'paymentStatusId': instance.paymentStatusId,
      'currencySymbol': instance.currencySymbol,
      'currencyCode': instance.currencyCode,
      'formatedCreatedDate': instance.formatedCreatedDate,
      'formatedModifiedDate': instance.formatedModifiedDate,
      'donationDate': instance.donationDate
    };
