class SaveDonationRequestModel {
  final int? donationId;
  final String? receiptNumber;
  final int? donarId;
  final String? donarName;
  final String? email;
  final String? countryPhoneCode;
  final String? contactNumber;
  final String? donationAmount;
  final String? address;
  final int? paymentStatusId;
  final String? currencySymbol;
  final String? currencyCode;
  final String? taxIdentificationNumber;
  final int? donationCauseId;
  final String? specialInstructions;
  final bool? isOfficialReceiptRequired;

  SaveDonationRequestModel(
      {this.donationId,
      this.receiptNumber,
      this.donarId,
      this.donarName,
      this.email,
      this.countryPhoneCode,
      this.contactNumber,
      this.donationAmount,
      this.address,
      this.paymentStatusId,
      this.currencySymbol,
      this.currencyCode,
      this.taxIdentificationNumber,
      this.donationCauseId,
      this.isOfficialReceiptRequired,
      this.specialInstructions});

  factory SaveDonationRequestModel.fromJson(Map<String, dynamic> data) =>
      _$SaveDonationRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$SaveDonationRequestModelToJson(this);
}

SaveDonationRequestModel _$SaveDonationRequestModelFromJson(
        Map<String, dynamic> json) =>
    SaveDonationRequestModel(
      donationId: json['DonationId'] as int?,
      receiptNumber: json['ReceiptNumber'] as String?,
      donarId: json['DonarId'] as int?,
      donarName: json['DonarName'] as String?,
      email: json['Email'] as String?,
      countryPhoneCode: json['CountryPhoneCode'] as String?,
      contactNumber: json['ContanctNumber'] as String?,
      donationAmount: json['DonationAmount'] as String?,
      address: json['Address'] as String?,
      paymentStatusId: json['PaymentStatusId'] as int?,
      currencySymbol: json['CurrencySymbol'] as String?,
      currencyCode: json['CurrencyCode'] as String?,
      taxIdentificationNumber: json['TaxIdentificationNumber'] as String?,
      donationCauseId: json['DonationCauseId'] as int?,
      isOfficialReceiptRequired: json['IsOfficialReceiptRequired'] as bool?,
      specialInstructions: json['SpecialInstructions'] as String?,
    );

Map<String, dynamic> _$SaveDonationRequestModelToJson(
        SaveDonationRequestModel instance) =>
    <String, dynamic>{
      "DonationId": instance.donationId,
      "ReceiptNumber": instance.receiptNumber,
      "DonarId": instance.donarId,
      "DonarName": instance.donarName,
      "Email": instance.email,
      "CountryPhoneCode": instance.countryPhoneCode,
      "ContanctNumber": instance.contactNumber,
      "DonationAmount": instance.donationAmount,
      "Address": instance.address,
      "PaymentStatusId": instance.paymentStatusId,
      "CurrencySymbol": instance.currencySymbol,
      "CurrencyCode": instance.currencyCode,
      "TaxIdentificationNumber": instance.taxIdentificationNumber,
      "DonationCauseId": instance.donationCauseId,
      "IsOfficialReceiptRequired": instance.isOfficialReceiptRequired,
      "SpecialInstructions": instance.specialInstructions,
    };
