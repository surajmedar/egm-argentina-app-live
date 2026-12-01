class AddAddressRequestModel {
  final int? addressId;
  final int? userId;
  final String? displayName;
  final String? addressLine1;
  final String? addressLine2;
  final String? addressLine3;
  final String? landmark;
  final int? countryId;
  final int? stateId;
  final int? cityId;
  final String? pinCode;
  final String? emailId;
  final String? countryPhoneCode;
  final String? contactNumber;

  AddAddressRequestModel({
    this.addressId,
    this.userId,
    this.displayName,
    this.addressLine1,
    this.addressLine2,
    this.addressLine3,
    this.landmark,
    this.countryId,
    this.stateId,
    this.cityId,
    this.pinCode,
    this.emailId,
    this.countryPhoneCode,
    this.contactNumber,
  });

  factory AddAddressRequestModel.fromJson(Map<String, dynamic> data) =>
      _$AddAddressRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$AddAddressRequestModelToJson(this);
}

AddAddressRequestModel _$AddAddressRequestModelFromJson(
    Map<String, dynamic> json) =>
    AddAddressRequestModel(
      addressId: json['addressId'] as int?,
      userId: json['userId'] as int?,
      displayName: json['displayName'] as String?,
      addressLine1: json['addressLine1'] as String?,
      addressLine2: json['addressLine2'] as String?,
      addressLine3: json['addressLine3'] as String?,
      landmark: json['landmark'] as String?,
      countryId: json['countryId'] as int?,
      stateId: json['stateId'] as int?,
      cityId: json['cityId'] as int?,
      pinCode: json['pinCode'] as String?,
      emailId: json['emailId'] as String?,
      countryPhoneCode: json['countryPhoneCode'] as String?,
      contactNumber: json['contactNumber'] as String?,
    );

Map<String, dynamic> _$AddAddressRequestModelToJson(
    AddAddressRequestModel instance) => <String, dynamic>{
  'addressId': instance.addressId,
  'userId': instance.userId,
  'displayName': instance.displayName,
  'addressLine1': instance.addressLine1,
  'addressLine2': instance.addressLine2,
  'addressLine3': instance.addressLine3,
  'landmark': instance.landmark,
  'countryId': instance.countryId,
  'stateId': instance.stateId,
  'cityId': instance.cityId,
  'pinCode': instance.pinCode,
  'emailId': instance.emailId,
  'countryPhoneCode': instance.countryPhoneCode,
  'contactNumber': instance.contactNumber,
};