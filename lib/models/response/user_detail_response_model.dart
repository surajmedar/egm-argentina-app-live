class UserDetailResponseModel {
  final UserModel? userModel;
  final bool? result;
  final String? message;

  UserDetailResponseModel(
      {this.userModel,
        this.result,
        this.message});

  factory UserDetailResponseModel.fromJson(Map<String, dynamic> data) =>
      _$UserDetailResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$UserDetailResponseModelToJson(this);
}

UserDetailResponseModel _$UserDetailResponseModelFromJson(Map<String, dynamic> json) =>
    UserDetailResponseModel(
      userModel: json['userModel'] == null
          ? null
          : UserModel.fromJson(json['userModel'] as Map<String, dynamic>),
      result: json['result'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$UserDetailResponseModelToJson(UserDetailResponseModel instance) =>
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
  final int? roleId;
  final int? roleTypeId;
  final String? message;
  final String? profileImageName;
  final String? mediaPath;
  final String? mediaUniqueName;

  UserModel(
      {this.userId,
        this.fName,
        this.mName,
        this.lName,
        this.fullName,
        this.userName,
        this.email,
        this.roleId,
        this.roleTypeId,
        this.message,
        this.profileImageName,
        this.mediaPath,
        this.mediaUniqueName,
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
      roleId: json['roleId'] as int?,
      roleTypeId: json['roleTypeId'] as int?,
      message: json['message'] as String?,
      profileImageName: json['profileImageName'] as String?,
      mediaPath: json['mediaPath'] as String?,
      mediaUniqueName: json['mediaUniqueName'] as String?,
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
      'roleId': instance.roleId,
      'roleTypeId': instance.roleTypeId,
      'message': instance.message,
      'profileImageName': instance.profileImageName,
      'mediaPath': instance.mediaPath,
      'mediaUniqueName': instance.mediaUniqueName,
    };