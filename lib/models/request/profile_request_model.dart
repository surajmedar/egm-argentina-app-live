class ProfileRequestModel {
  final int? userId;
  final int? mediaId;
  final int? defaultLocaleId;
  final String? fName;
  final String? lName;
  final String? email;
  final String? countryPhoneCode;
  final String? contactNumber;

  ProfileRequestModel({
    this.userId,
    this.mediaId,
    this.defaultLocaleId,
    this.fName,
    this.lName,
    this.email,
    this.countryPhoneCode,
    this.contactNumber,
  });

  factory ProfileRequestModel.fromJson(Map<String, dynamic> data) =>
      _$ProfileRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$ProfileRequestModelToJson(this);
}

ProfileRequestModel _$ProfileRequestModelFromJson(
    Map<String, dynamic> json) =>
    ProfileRequestModel(
      userId: json['UserId'] as int?,
      mediaId: json['MediaId'] as int?,
      defaultLocaleId: json['DefaultLocaleId'] as int?,
      fName: json['FName'] as String?,
      lName: json['LName'] as String?,
      email: json['Email'] as String?,
      countryPhoneCode: json['CountryPhoneCode'] as String?,
      contactNumber: json['ContactNumber'] as String?,
    );

Map<String, dynamic> _$ProfileRequestModelToJson(
    ProfileRequestModel instance) =>
    <String, dynamic>{
      'UserId': instance.userId,
      'MediaId': instance.mediaId,
      'DefaultLocaleId': instance.defaultLocaleId,
      'FName': instance.fName,
      'LName': instance.lName,
      'Email': instance.email,
      'CountryPhoneCode': instance.countryPhoneCode,
      'ContactNumber': instance.contactNumber,
    };