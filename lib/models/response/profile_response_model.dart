
class ProfileResponseModel {
  final UserModel? userModel;
  final bool? result;
  final String? message;

  ProfileResponseModel(
      {this.userModel,
        this.result,
        this.message});

  factory ProfileResponseModel.fromJson(Map<String, dynamic> data) =>
      _$ProfileResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$ProfileResponseModelToJson(this);
}

ProfileResponseModel _$ProfileResponseModelFromJson(Map<String, dynamic> json) =>
    ProfileResponseModel(
      userModel: json['userModel'] == null
          ? null
          : UserModel.fromJson(json['userModel'] as Map<String, dynamic>),
      result: json['result'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ProfileResponseModelToJson(ProfileResponseModel instance) =>
    <String, dynamic>{
      'userModel': instance.userModel,
      'result': instance.result,
      'message': instance.message,
    };


class UserModel {
  final int? userId;
  final String? fName;
  final String? mName;
  final String? lName;
  final String? fullName;
  final String? userName;
  final String? email;
  final String? countryPhoneCode;
  final String? contactNumber;
  final int? mediaId;

  UserModel(
      {this.userId,
        this.fName,
        this.mName,
        this.lName,
        this.fullName,
        this.userName,
        this.email,
        this.countryPhoneCode,
        this.contactNumber,
        this.mediaId,
      });

  factory UserModel.fromJson(Map<String, dynamic> data) =>
      _$UserModelFromJson(data);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

UserModel _$UserModelFromJson(Map<String, dynamic> json) =>
    UserModel(
      userId: json['userId'] as int?,
      fName: json['fName'] as String?,
      mName: json['mName'] as String?,
      lName: json['lName'] as String?,
      fullName: json['fullName'] as String?,
      userName: json['userName'] as String?,
      email: json['email'] as String?,
      countryPhoneCode: json['countryPhoneCode'] as String?,
      contactNumber: json['contactNumber'] as String?,
      mediaId: json['mediaId'] as int?,
    );

Map<String, dynamic> _$UserModelToJson(UserModel instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'fName': instance.fName,
      'mName': instance.mName,
      'lName': instance.lName,
      'fullName': instance.fullName,
      'userName': instance.userName,
      'email': instance.email,
      'countryPhoneCode': instance.countryPhoneCode,
      'contactNumber': instance.contactNumber,
      'mediaId': instance.mediaId,
    };