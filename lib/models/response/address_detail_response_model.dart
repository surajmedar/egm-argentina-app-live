
class AddressDetailResponseModel {
  final AddressModel? addressModel;
  final bool? result;
  final String? message;

  AddressDetailResponseModel(
      {this.addressModel,
        this.result,
        this.message});

  factory AddressDetailResponseModel.fromJson(Map<String, dynamic> data) =>
      _$AddressDetailResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$AddressDetailResponseModelToJson(this);
}

AddressDetailResponseModel _$AddressDetailResponseModelFromJson(Map<String, dynamic> json) =>
    AddressDetailResponseModel(
      addressModel: json['addressModel'] == null
          ? null
          : AddressModel.fromJson(json['addressModel'] as Map<String, dynamic>),
      result: json['result'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$AddressDetailResponseModelToJson(AddressDetailResponseModel instance) =>
    <String, dynamic>{
      'addressModel': instance.addressModel,
      'result': instance.result,
      'message': instance.message,
    };


class AddressModel {
  final int? addressId;
  final int? pinCode;
  final String? addressLine1;
  final String? addressLine2;
  final String? addressLine3;
  final String? landmark;
  final String? displayName;
  final String? emailId;
  final String? contactNumber;
  final String? countryName;
  final String? stateName;
  final String? cityName;
  final String? result;
  final String? countryPhoneCode;
  final String? isSuccess;
  final int? countryId;
  final int? stateId;
  final int? cityId;

  AddressModel(
      {
        this.addressId,
        this.pinCode,
        this.addressLine1,
        this.addressLine2,
        this.addressLine3,
        this.landmark,
        this.displayName,
        this.emailId,
        this.contactNumber,
        this.countryName,
        this.stateName,
        this.cityName,
        this.result,
        this.countryPhoneCode,
        this.isSuccess,
        this.countryId,
        this.stateId,
        this.cityId,
      });

  factory AddressModel.fromJson(Map<String, dynamic> data) =>
      _$AddressModelFromJson(data);

  Map<String, dynamic> toJson() => _$AddressModelToJson(this);
}

AddressModel _$AddressModelFromJson(Map<String, dynamic> json) =>
    AddressModel(
      addressId: json['addressId'] as int?,
      pinCode: json['pinCode'] as int?,
      addressLine1: json['addressLine1'] as String?,
      addressLine2: json['addressLine2'] as String?,
      addressLine3: json['addressLine3'] as String?,
      landmark: json['landmark'] as String?,
      displayName: json['displayName'] as String?,
      emailId: json['emailId'] as String?,
      contactNumber: json['contactNumber'] as String?,
      countryName: json['countryName'] as String?,
      stateName: json['stateName'] as String?,
      cityName: json['cityName'] as String?,
      result: json['result'] as String?,
      countryPhoneCode: json['countryPhoneCode'] as String?,
      isSuccess: json['isSuccess'] as String?,
      countryId: json['countryId'] as int?,
      stateId: json['stateId'] as int?,
      cityId: json['cityId'] as int?,
    );

Map<String, dynamic> _$AddressModelToJson(AddressModel instance) =>
    <String, dynamic>{
      'addressId': instance.addressId,
      'pinCode': instance.pinCode,
      'displayName': instance.displayName,
      'emailId': instance.emailId,
      'contactNumber': instance.contactNumber,
      'countryName': instance.countryName,
      'stateName': instance.stateName,
      'cityName': instance.cityName,
      'result': instance.result,
      'countryPhoneCode': instance.countryPhoneCode,
      'isSuccess': instance.isSuccess,
      'countryId': instance.countryId,
      'stateId': instance.stateId,
      'cityId': instance.cityId,
    };