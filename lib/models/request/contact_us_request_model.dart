class ContactUsRequestModel {
  final int? enquiryId;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? countryPhoneCode;
  final String? contactNumber;
  final String? message;
  final int? enquiryStatusId;

  ContactUsRequestModel({
    this.enquiryId,
    this.firstName,
    this.lastName,
    this.email,
    this.countryPhoneCode,
    this.contactNumber,
    this.message,
    this.enquiryStatusId,
  });

  factory ContactUsRequestModel.fromJson(Map<String, dynamic> data) =>
      _$ContactUsRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$ContactUsRequestModelToJson(this);
}

ContactUsRequestModel _$ContactUsRequestModelFromJson(
        Map<String, dynamic> json) =>
    ContactUsRequestModel(
      enquiryId: json['EnquiryId'] as int?,
      firstName: json['FirstName'] as String?,
      lastName: json['LastName'] as String?,
      email: json['Email'] as String?,
      countryPhoneCode: json['CountryPhoneCode'] as String?,
      contactNumber: json['ContactNumber'] as String?,
      message: json['Message'] as String?,
      enquiryStatusId: json['EnquiryStatusId'] as int?,
    );

Map<String, dynamic> _$ContactUsRequestModelToJson(
        ContactUsRequestModel instance) =>
    <String, dynamic>{
      'EnquiryId': instance.enquiryId,
      'FirstName': instance.firstName,
      'LastName': instance.lastName,
      'Email': instance.email,
      'CountryPhoneCode': instance.countryPhoneCode,
      'ContactNumber': instance.contactNumber,
      'Message': instance.message,
      'EnquiryStatusId': instance.enquiryStatusId,
    };
